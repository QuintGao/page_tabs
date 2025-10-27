import { PageBuildCallback, PageController } from '../controller/PageController';
import { TabItem } from '../model/TabItem';
import { utils } from '../utils/utils';

@ComponentV2
struct TabBackground {
  @BuilderParam backgroundBuilder: () => void

  build() {
    Column() {
      this.backgroundBuilder()
    }
  }
}

@ComponentV2
struct TabIndicator {
  @BuilderParam customBuilder: () => void;

  build() {
    this.customBuilder();
  }
}

// tabView
@Builder
export function tabView(controller: PageController) {
  if (controller.config.backgroundBuilder) {
    Stack() {
      TabBackground({ backgroundBuilder: controller.config.backgroundBuilder })
        .width('100%')
        .height('100%')
      TabView(controller)
    }
    .width('100%')
    .height(tabFullHeight(controller))
  } else {
    TabView(controller)
  }
}

@Builder
function TabView(controller: PageController) {
  Column() {
    // 标签栏
    TabBar(controller)
    // 指示器
    Indicator(controller)
  }
  .backgroundColor((controller.config.backgroundImage || controller.config.backgroundBuilder) ? undefined : utils.getValue(controller.config.backgroundColor, Color.White))
  .backgroundImage(controller.config.backgroundImage)
  .backgroundImageSize(ImageSize.Cover)
  .width('100%')
  .onAreaChange((_, newValue) => {
    controller.onTabAreaChange(newValue);
  })
  .margin({
    top: controller.config.tabPosition === 'overlay' ? controller.config.tabTopMargin : 0
  })
}

// contentView
@Builder
export function contentView(controller: PageController, pageBuild: PageBuildCallback) {
  ContentView({
    controller: controller,
    pageBuild: pageBuild
  })
}

// 标签栏
@Builder
export function TabBar(controller: PageController) {
  Scroll(controller.scroller) {
    Row({
      space: controller.needAverageTab ? 0 : utils.getValue(controller.config.tabMargin, 8)
    }) {
      TabBarItem(controller)
    }
    .width('100%')
    .height('100%')
    .justifyContent(controller.tabFlexAlign)
    .alignItems(utils.getValue(controller.config.verticalAlign, VerticalAlign.Bottom))
  }
  .width('100%')
  .padding(controller.needAverageTab ? undefined : {
    left: utils.getValue(controller.config.contentLeft, 16),
    right: utils.getValue(controller.config.contentRight, 16)
  })
  .height(controller.getTabHeight())
  .scrollable(ScrollDirection.Horizontal)
  .scrollBar(BarState.Off)
  .edgeEffect(EdgeEffect.Spring)
  .onWillScroll((xOffset) => {
    controller.indicatorLeft -= xOffset;
  })
  .onScrollStart(() => {
    controller.indicatorAnimateTo(controller.currentIndex);
  })
  .onScrollStop(() => {
    controller.indicatorAnimateTo(controller.currentIndex)
  })
}

// 标签栏item
@Builder
export function TabBarItem(controller: PageController) {
  ForEach(controller.items, (item: TabItem, index: number) => {
    Stack({ alignContent: Alignment.TopEnd }) {
      Stack() {
        if (item.title !== undefined && item.image !== undefined) {
          if (controller.imagePosition(item) === 'left' || controller.imagePosition(item) === 'right') {
            HorizontalItem(item, index, controller)
          } else {
            VerticalItem(item, index, controller)
          }
        } else if (item.title !== undefined) {
          TextItem(item, index, controller)
        } else if (item.image !== undefined) {
          ImageItem(item, index, controller)
        }
      }
      .id(index.toString())
      .onAreaChange((_, newValue) => {
        controller.onTabItemAreaChange(index, newValue);
      })
      .onClick(() => {
        controller.changeTo(index);
      })
      .width(controller.getItemWidth(index))
      .height(controller.getItemHeight(index))
    }
  }, (item: TabItem, index: number) => JSON.stringify(item) + index)
}

// 横向布局
@Builder
export function HorizontalItem(item: TabItem, index: number, controller: PageController) {
  Row({ space: utils.getValue(item.margin, 5) }) {
    if (controller.imagePosition(item) === 'left') {
      ImageItem(item, index, controller)
      TextItem(item, index, controller)
    } else {
      TextItem(item, index, controller)
      ImageItem(item, index, controller)
    }
  }
}

// 纵向布局
@Builder
export function VerticalItem(item: TabItem, index: number, controller: PageController) {
  Column({ space: utils.getValue(item.margin, 5) }) {
    if (controller.imagePosition(item) === 'top') {
      ImageItem(item, index, controller)
      TextItem(item, index, controller)
    } else {
      TextItem(item, index, controller)
      ImageItem(item, index, controller)
    }
  }
}

@Builder
export function TextItem(item: TabItem, index: number, controller: PageController) {
  Text(item.title)
    .fontSize(controller.getTextFontSize(index))
    .fontWeight(controller.getTextFontWeight(index))
    .fontColor(controller.getTextFontColor(index))
}

@Builder
export function ImageItem(item: TabItem, index: number, controller: PageController) {
  Image(item.image)
    .objectFit(ImageFit.Cover)
    .width(controller.getImageWidth(index))
    .height(controller.getImageHeight(index))
}

@Builder
export function Indicator(controller: PageController) {
  Column() {
    if (controller.indicator) {
      if (controller.indicator.customBuilder) {
        TabIndicator({ customBuilder: controller.indicator.customBuilder })
      } else if (controller.indicator.image) {
        Image(controller.indicator.image)
          .objectFit(ImageFit.Cover)
          .width('100%')
          .height('100%')
      }
    }
  }
  .backgroundColor(indicatorBackgroundColor(controller))
  .width(controller.indicatorWidth)
  .height(indicatorHeight(controller))
  .borderRadius(indicatorRadius(controller))
  .margin({ left: controller.indicatorLeft, top: utils.getValue(controller.indicator.margin, 5)})
  .alignSelf(ItemAlign.Start)
}

@ComponentV2
struct ContentView {
  @Param controller?: PageController = undefined;
  @BuilderParam pageBuild: PageBuildCallback;

  build() {
    Swiper(this.controller?.swiperController) {
      LazyForEach(this.controller?.dataSource, (item: number) => {
        Column() {
          if (this.controller && this.pageBuild) {
            this.pageBuild(this.controller.items[item], item, this.controller);
          }
        }
        .onAreaChange((_, newValue) => {
          const width = Number.parseFloat(newValue.width.toString());
          this.controller!.swiperWidth = Number.isNaN(width) ? 0 : width;
        })
      }, (item: number) => JSON.stringify(item))
    }
    .onChange((index) => {
      this.controller?.swiperOnChange(index);
    })
    .cachedCount(utils.getValue(this.controller?.cacheCount, 2))
    .index(this.controller?.swiperIndex)
    .indicator(false)
    .curve(this.controller?.animationCurve)
    .loop(false)
    .onAnimationStart((_, targetIndex) => {
      this.controller?.onAnimationStart(targetIndex);
    })
    .onAnimationEnd((index) => {
      this.controller?.onAnimationEnd(index);
    })
    .onGestureSwipe((index, event) => {
      this.controller?.onGestureSwipe(index, event);
    })
    .width('100%')
    .height(this.controller?.config.tabPosition === 'overlay' ? '100%' : undefined)
    .layoutWeight(this.controller?.config.tabPosition === 'overlay' ? undefined : 1)
  }
}

// tab整体高度（tab+间距+indicator高度）
function tabFullHeight(controller: PageController) {
  let height = controller.getTabHeight();
  height += utils.getValue(controller.indicator.margin, 5);
  height += indicatorHeight(controller);
  return height;
}

// 指示器背景色
function indicatorBackgroundColor(controller: PageController) {
  const indicator = controller.indicator;
  if (indicator.customBuilder === undefined && indicator.image === undefined) {
    return utils.getValue(indicator.color, Color.Red)
  }
  return undefined
}

// 指示器高度
function indicatorHeight(controller: PageController) {
  return utils.getValue(controller.indicator.height, 4);
}

// 指示器圆角
function indicatorRadius(controller: PageController) {
  const indicator = controller.indicator;
  if (indicator.image) {
    return undefined;
  }
  if (indicator.radius) {
    return indicator.radius;
  }
  return utils.getValue(indicator.height, 4) / 2;
}