import { Indicator, TabConfig, TabItem } from "../model/TabItem"
import { ComponentUtils, curves } from "@kit.ArkUI";
import { utils } from "../utils/utils";
import { PageConfig } from "../model/PageConfig";
import { TabDataSource } from "../model/TabDataSource";
import { handleListener, PageListener } from "./PageListener";

// 滑动状态
export enum SwiperState {
  Idle, // 闲置
  Drag, // 拖拽
  Anim, // 动画
}

export type PageBuildCallback = (item: TabItem, index: number, controller?: PageController) => void;

@ObservedV2
export class PageController {
  // listener
  listener?: PageListener
  // 数据源
  @Trace items: TabItem[] = [];

  // tab配置
  @Trace config: TabConfig = {};

  // 指示器配置
  @Trace indicator: Indicator = {};

  // 默认索引
  defaultIndex: number = 0;

  // 缓存页面，默认2
  cacheCount?: number = 2;

  // 标签栏scroller
  scroller: Scroller = new Scroller();

  // 页面滑动控制器
  swiperController: SwiperController = new SwiperController();

  // 页面数据源
  dataSource: TabDataSource = new TabDataSource([]);

  // 页面宽度
  pageWidth: number = 0;

  // uiContext
  private uiContext?: UIContext;
  private widths: number[] = [];

  @Trace currentIndex: number = 0; // 当前索引
  @Trace swiperIndex: number = 0; // 内容区域页号
  @Trace swiperWidth: number = 0; // 内容区域宽度
  @Trace swiperState: SwiperState = SwiperState.Idle; // 滑动状态
  @Trace swiperRatio: number = 0; // 滑动进度
  @Trace indicatorWidth: number = 0; // 指示器宽度
  @Trace indicatorLeft: number = 0; // 指示器左边距离
  @Trace nextIndex: number = 0; // 滑动时对应的目标索引
  @Trace lastIndex: number = -1; // 上一个索引
  @Trace needAverageTab: boolean = false; // 是否平分item
  @Trace tabFlexAlign: FlexAlign = FlexAlign.Center;

  animationDuration: number = 500; // 动画时长
  animationCurve: ICurve = curves.interpolatingSpring(7, 1, 328, 34);

  constructor() {}

  init(uiContext: UIContext, items: TabItem[], pageConfig: PageConfig) {
    this.uiContext = uiContext;
    this.items = items;
    this.config = pageConfig.tabConfig ?? {};
    this.indicator = pageConfig.indicator ?? {};
    this.defaultIndex = pageConfig.defaultIndex ?? 0;
    this.cacheCount = pageConfig.cacheCount ?? 2;
    this.widths = [];
    this.dataSource = new TabDataSource(
      items.map((_, i) => {
        this.widths.push(0);
        return i;
      })
    )
    this.setupDefaultValue();
    this.currentIndex = this.defaultIndex;
    this.swiperIndex = this.defaultIndex;
    this.onChange(this.defaultIndex, true);
    this.defaultIndex = -1;
  }

  // 设置默认值
  private setupDefaultValue() {
    if (this.config.normalFont === undefined) {
      this.config.normalFont = { weight: FontWeight.Normal, size: 16 }
    }
    if (this.config.selectColor === undefined) {
      this.config.selectFont = { weight: FontWeight.Bold, size: 18 }
    }
    if (this.config.normalColor === undefined) {
      this.config.normalColor = Color.Black;
    }
    if (this.config.selectColor === undefined) {
      this.config.selectColor = Color.Red;
    }
  }

  refreshConfig() {
    this.checkIsNeedAverageTab();
    setTimeout(() => {
      this.indicatorAnimateTo(this.currentIndex, false);
    }, 20);
  }

  changeCallBack?: (index: number) => void

  onTabAreaChange(value: Area) {
    const width = Number.parseFloat(value.width.toString());
    const newWidth = Number.isNaN(width) ? 0 : width;
    if (this.pageWidth != newWidth && newWidth !== 0) {
      this.pageWidth = newWidth;
      this.checkIsNeedAverageTab();
      setTimeout(() => {
        this.indicatorAnimateTo(this.currentIndex);
      }, 20)
    }
  }

  onTabItemAreaChange(index: number, value: Area) {
    if (this.currentIndex === index && (this.indicatorWidth === 0 && this.indicatorLeft === 0)) {
      if (value.globalPosition.x !== undefined) {
        const positionX = Number.parseFloat(value.globalPosition.x.toString());
        this.indicatorLeft = Math.round(Number.isNaN(positionX) ? 0 : positionX);
      }
      const width = Number.parseFloat(value.width.toString());
      this.indicatorWidth = Math.round(Number.isNaN(width) ? 0 : width);
      if (this.indicator.width !== 0 && this.indicator.width !== undefined) {
        this.indicatorLeft = Math.round(this.indicatorLeft + (this.indicatorWidth - this.indicator.width) / 2);
        this.indicatorWidth = Math.round(this.indicator.width);
      }
    }
  }

  swiperOnChange(index: number) {
    this.swiperIndex = index;
    this.onChange(index, true);
  }

  onAnimationStart(index: number) {
    this.currentIndex = index;
    this.onChange(index, true);
    this.indicatorAnimateTo(index);
    this.swiperState = SwiperState.Anim;
  }

  onAnimationEnd(index: number) {
    this.scrollIntoView(index);
    this.indicatorAnimateTo(index);
    this.swiperState = SwiperState.Idle;
    this.onChange(index, true);
  }

  onGestureSwipe(index: number, event: SwiperAnimationEvent) {
    const currentInfo = this.getCurrentItemInfo(index, event);
    this.currentIndex = currentInfo.index;
    this.onChange(this.currentIndex, false);
    this.indicatorLeft = Math.round(currentInfo.left);
    this.indicatorWidth = Math.round(currentInfo.width);
    this.swiperRatio = currentInfo.ratio;
    this.swiperState = SwiperState.Drag;
  }

  changeTo(index: number) {
    this.currentIndex = index;
    this.onChange(index, true);
    this.scrollIntoView(index);
    this.indicatorAnimateTo(index);
    this.swiperIndex = index;
  }

  imagePosition(item: TabItem) {
    return utils.getValue(item.imagePosition, 'left');
  }

  // 获取屏幕宽度，用于计算选中标签所需要的偏移量
  getDisplayWidth() {
    return this.pageWidth;
  }

  // 计算所有标签宽度，判断是否需要均分
  checkIsNeedAverageTab() {
    let average = utils.getValue(this.config.isAverageTab, true)
    // 获取宽度之和
    let width = 0
    this.items.forEach((_, index) => {
      width += this.getItemWidth(index)
    })
    let left = utils.getValue(this.config.contentLeft, 16)
    let right = utils.getValue(this.config.contentRight, 16)
    let margin = utils.getValue(this.config.tabMargin, 8)
    width += left
    width += right
    width += (this.items.length - 1) * margin
    let displayWidth = this.getDisplayWidth()

    if (width < displayWidth) {
      this.needAverageTab = average;
    }
    this.refreshTabFlexAlign();
  }

  // 获取标签的起始位置和宽度，决定下划线的位置和宽度
  private getItemInfo(index: number): Record<string, number> {
    let uiContext: UIContext | undefined = this.uiContext;
    if (!uiContext) {
      return { 'left': 0, 'width': 0 };
    }
    let componentUtils: ComponentUtils = uiContext?.getComponentUtils()
    let rectangle = componentUtils.getRectangleById(index.toString())
    let left = uiContext?.px2vp(rectangle.screenOffset.x)
    let width = uiContext?.px2vp(rectangle.size.width)
    if (this.widths[index] !== 0) {
      width = this.widths[index]
    }
    return { 'left': left, 'width': width }
  }

  // 获取标签的尺寸
  getItemTitleSize(item: TabItem) {
    const font = this.config.selectFont;
    return this.uiContext?.getMeasureUtils().measureTextSize({
      textContent: utils.getValue(item.title, ''),
      fontSize: font?.size,
      fontWeight: font?.weight,
      fontStyle: font?.style,
      fontFamily: font?.family
    }) ?? { width: 0, height: 0 }
  }

  // 计算标签宽度
  getItemWidth(index: number): number {
    let item = this.items[index]
    let width = this.widths[index];
    if (width !== 0) {
      return width
    }
    let titleWidth = this.uiContext?.px2vp(Number(this.getItemTitleSize(item).width))
    titleWidth = utils.getValue(item.titleWidth, titleWidth)
    let imageWidth = utils.getValue(item.imageWidth, 16)
    imageWidth = imageWidth * utils.getValue(this.config.imageScale, 1)
    let margin = utils.getValue(item.margin, 5)
    if (item.title !== undefined && item.image !== undefined) {
      let position = this.imagePosition(item);
      if (position === 'left' || position === 'right') {
        width = titleWidth + margin + imageWidth
      } else {
        width = Math.max(titleWidth, imageWidth)
      }
    } else if (item.title !== undefined) {
      width = titleWidth
    } else if (item.image !== undefined) {
      width = imageWidth
    }
    width = Math.round(width);

    // 缓存width
    this.widths[index] = width

    return width
  }

  // 计算标签高度
  getItemHeight(index: number): number {
    let item = this.items[index]
    let titleHeight = this.uiContext?.px2vp(Number(this.getItemTitleSize(item).height)) ?? 0
    titleHeight = utils.getValue(item.titleHeight, titleHeight)
    let imageHeight = utils.getValue(item.imageHeight, 16)
    imageHeight = imageHeight * utils.getValue(this.config.imageScale, 1)
    let margin = utils.getValue(item.margin, 5)
    if (item.title !== undefined && item.image !== undefined) {
      let position = this.imagePosition(item);
      if (position === 'left' || position === 'right') {
        return Math.max(titleHeight, imageHeight)
      } else {
        return titleHeight + margin + imageHeight
      }
    } else if (item.title !== undefined) {
      return titleHeight
    } else if (item.image !== undefined) {
      return imageHeight
    }
    return 0
  }

  // 获取标签栏高度
  getTabHeight(): number {
    if (this.config.tabHeight !== undefined) {
      return this.config.tabHeight
    }
    // 循环获取最大高度
    let tabHeight = 0
    this.items.forEach((_item, index) => {
      let itemHeight = this.getItemHeight(index)
      if (itemHeight > tabHeight) {
        tabHeight = itemHeight
      }
    })
    return tabHeight
  }

  // 获取标签水平对齐方式
  refreshTabFlexAlign() {
    if (this.needAverageTab) {
      this.tabFlexAlign = FlexAlign.SpaceEvenly;
    } else {
      if (this.config.horizontalAlign) {
        switch (this.config.horizontalAlign) {
          case HorizontalAlign.Start: this.tabFlexAlign = FlexAlign.Start; break;
          case HorizontalAlign.Center: this.tabFlexAlign = FlexAlign.Center; break;
          case HorizontalAlign.End: this.tabFlexAlign = FlexAlign.End; break;
        }
      } else {
        this.tabFlexAlign = FlexAlign.Center;
      }
    }
  }

  // 根据状态是否选中，确定标签的字体大小
  getTextFontSize(index: number): number {
    let minFontSize = this.config.normalFont?.size as number
    let maxFontSize = this.config.selectFont?.size as number
    if (maxFontSize < minFontSize) {
      maxFontSize = minFontSize
    }
    const isSizeScale = utils.getValue(this.config.isSizeScale, true)
    if (this.swiperState === SwiperState.Drag && isSizeScale) {
      if (this.swiperIndex === index) {
        return utils.interpolation(minFontSize, maxFontSize, 1 - this.swiperRatio)
      }
      if (this.nextIndex === index) {
        return utils.interpolation(minFontSize, maxFontSize, this.swiperRatio)
      }
    }
    return this.currentIndex === index ? maxFontSize : minFontSize
  }

  // 根据状态是否选中，确定标签文字的字重
  getTextFontWeight(index: number): FontWeight | number | string | undefined {
    let normalFontWeight = this.config.normalFont?.weight
    let selectFontWeight = this.config.selectFont?.weight
    return this.currentIndex === index ? selectFontWeight : normalFontWeight
  }

  // 根据状态是否选中，确定标签文字颜色
  getTextFontColor(index: number): ResourceColor {
    let normalColor = this.config.normalColor!
    let selectColor = this.config.selectColor!
    const isColorGradient = utils.getValue(this.config.isColorGradient, true)
    if (this.swiperState === SwiperState.Drag && isColorGradient) {
      if (this.swiperIndex === index) {
        return utils.interpolationColor(normalColor, selectColor, 1 - this.swiperRatio)
      }
      if (this.nextIndex === index) {
        return utils.interpolationColor(normalColor, selectColor, this.swiperRatio)
      }
    }
    return this.currentIndex === index ? selectColor : normalColor
  }

  // 根据状态是否选中，确定图片宽度
  getImageWidth(index: number): number {
    let width = utils.getValue(this.items[index].imageWidth, 16)
    let normalWidth = width
    let selectWidth = width * utils.getValue(this.config.imageScale, 1)
    const isImageScale =  utils.getValue(this.config.isImageScale, true)
    if (this.swiperState == SwiperState.Drag && isImageScale) {
      if (this.swiperIndex === index) {
        return utils.interpolation(normalWidth, selectWidth, 1 - this.swiperRatio)
      }
      if (this.nextIndex == index) {
        return utils.interpolation(normalWidth, selectWidth, this.swiperRatio)
      }
    }
    return this.currentIndex === index ? selectWidth : normalWidth
  }

  // 根据状态是否选中，确定图片高度
  getImageHeight(index: number): number {
    let height = utils.getValue(this.items[index].imageHeight, 16)
    let normalHeight = height
    let selectHeight = height * utils.getValue(this.config.imageScale, 1)
    const isImageScale =  utils.getValue(this.config.isImageScale, true)
    if (this.swiperState === SwiperState.Drag && isImageScale) {
      if (this.swiperIndex === index) {
        return utils.interpolation(normalHeight, selectHeight, 1 - this.swiperRatio)
      }
      if (this.nextIndex == index) {
        return utils.interpolation(normalHeight, selectHeight, this.swiperRatio)
      }
    }
    return this.currentIndex === index ? selectHeight : normalHeight
  }

  // 获取当前选中标签的信息
  getCurrentItemInfo(index: number, event: TabsAnimationEvent): Record<string, number> {
    let nextIndex = index
    let swiperRatio = Math.abs(event.currentOffset / this.swiperWidth)
    if (index > 0 && event.currentOffset > 0) {
      nextIndex-- // 左滑
    } else if (index < this.items.length - 1 && event.currentOffset < 0) {
      nextIndex++ // 右滑
    } else {
      swiperRatio = 0
    }
    this.nextIndex = nextIndex
    let indexInfo = this.getItemInfo(index)
    let nextIndexInfo = this.getItemInfo(nextIndex)
    let currentIndex = index
    let currentLeft = indexInfo.left + (nextIndexInfo.left - indexInfo.left) * swiperRatio
    let currentWidth = indexInfo.width + (nextIndexInfo.width - indexInfo.width) * swiperRatio
    // 如果配置了指示器宽度，则使用配置的宽度
    if (this.indicator.width !== 0 && this.indicator.width !== undefined) {
      currentLeft = currentLeft + (currentWidth - this.indicator.width) / 2
      currentWidth = this.indicator.width
    }

    handleListener(this.listener?.scrollListeners, index, nextIndex, swiperRatio);

    return { 'ratio': swiperRatio, 'index': currentIndex, 'left': currentLeft, 'width': currentWidth }
  }

  // 控制标签所在scroll容器的偏移，保证选中标签居中显示，当选中标签左边的宽度有限时offset为0，右边同理
  scrollIntoView(index: number) {
    const indexInfo = this.getItemInfo(index)
    let left = indexInfo.left
    let width = indexInfo.width
    let screenWidth = this.getDisplayWidth()
    if (screenWidth < 100) {
      screenWidth = 300
    }
    let targetLeft = (screenWidth - width) / 2
    const offsetX: number = this.scroller.currentOffset().xOffset
    this.scroller.scrollTo({
      xOffset: Math.round(offsetX - (targetLeft - left)),
      yOffset: 0,
      animation: {
        duration: this.animationDuration,
        curve: this.animationCurve
      }
    })
  }

  // 指示器动画
  indicatorAnimateTo(index: number, animated: boolean = true) {
    const indexInfo = this.getItemInfo(index)
    let left = indexInfo.left
    let width = indexInfo.width
    if (this.indicator.width !== 0 && this.indicator.width !== undefined) {
      left = left + (width - this.indicator.width) / 2
      width = this.indicator.width
    }
    if (animated == true) {
      this.uiContext?.animateTo({
        duration: this.animationDuration,
        curve: this.animationCurve
      }, () => {
        this.indicatorLeft = Math.round(left)
        this.indicatorWidth = Math.round(width)
      })
    } else {
      this.indicatorLeft = Math.round(left);
      this.indicatorWidth = Math.round(width);
    }
  }

  // 切换索引
  onChange(index: number, isEnd: boolean) {
    if (this.defaultIndex !== -1) {
      setTimeout(() => {
        handleListener(this.listener?.indexListeners, index, isEnd);
      }, 100);
    } else {
      handleListener(this.listener?.indexListeners, index, isEnd);
    }
  }
}