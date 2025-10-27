import { TabItem } from "../model/TabItem";
import { PageBuildCallback, PageController } from '../controller/PageController'
import { PageConfig } from "../model/PageConfig";
import { contentView, tabView } from "../view/PageViews";
import { handleListener, PageListener } from "../controller/PageListener";

@ComponentV2
export struct PageScroll {
  // 控制器
  @Param controller: PageController = new PageController();
  // 监听器
  @Param listener: PageListener = new PageListener();
  // 数据源
  @Param items: TabItem[] = [];
  // 配置
  @Param pageConfig: PageConfig = {};
  // 主页是否可滚动，默认true
  @Param mainScrollEnabled: boolean = true;

  // headerView
  @BuilderParam headerView: (controller?: PageController) => void

  // 子页面
  @BuilderParam pageBuild: PageBuildCallback;

  // 滑动回调
  @Event onWillScroll: Optional<OnWillScrollCallback>;
  @Event onDidScroll: OnScrollCallback;
  @Event onScrollStart: VoidCallback;
  @Event onScrollStop: VoidCallback;

  // 悬停状态改变
  @Param scroller: Scroller = new Scroller();
  private headerHeight: number = 0;
  private isHover: boolean = false;

  aboutToAppear(): void {
    this.controller.init(this.getUIContext(), this.items, this.pageConfig);
    this.controller.listener = this.listener;
  }

  build() {
    Column() {
      if (this.mainScrollEnabled) {
        this.mainScrollView();
      } else {
        this.mainFixedView();
      }
    }
    .width('100%')
    .height('100%')
  }

  @Builder
  mainScrollView() {
    List({ scroller: this.scroller }) {
      ListItem() {
        this.headerView(this.controller)
      }
      .onAreaChange((_, newValue) => {
        const height = Number(newValue.height);
        if (height > 0) {
          this.headerHeight = height;
        }
      })

      ListItemGroup({ header: tabView(this.controller) }) {
        ListItem() {
          contentView(this.controller, this.pageBuild)
        }
      }
    }
    .sticky(StickyStyle.Header)  // 设置header悬停
    .edgeEffect(EdgeEffect.Spring, { alwaysEnabled: true })
    .nestedScroll({
      scrollForward: NestedScrollMode.PARENT_FIRST,
      scrollBackward: NestedScrollMode.SELF_FIRST
    })
    .scrollBar(BarState.Off)
    .enableScrollInteraction(false)
    .onWillScroll(this.onWillScroll)
    .onScrollStart(this.onScrollStart)
    .onScrollStop(this.onScrollStop)
    .onDidScroll((scrollOffset, scrollState) => {
      this.onDidScroll?.(scrollOffset, scrollState);
      const scrollY = this.scroller.currentOffset().yOffset;
      if (scrollY > this.headerHeight) {
        if (this.isHover) return;
        this.isHover = true;
        handleListener(this.listener?.hoverListeners, true);
      } else {
        if (!this.isHover) return;
        this.isHover = false;
        handleListener(this.listener?.hoverListeners, false);
      }
    })
  }

  @Builder
  mainFixedView() {
    this.headerView();
    Column() {
      tabView(this.controller)
      contentView(this.controller, this.pageBuild)
    }
    .layoutWeight(1)
  }
}