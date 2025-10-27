import { PageScroll, TabItem } from "@quint/page_tabs";
import { listPage } from "./SubListView";

@Entry
@Component
export struct PageScrollView {
  items: TabItem[] = [
    {
      title: '精选'
    },
    {
      title: '微博'
    },
    {
      title: '视频'
    },
    {
      title: '相册'
    }
  ]

  @State headerHeight: number = 300
  @State headerTranslateY: number = 0
  @State headerContainerHeight: number = 300

  private scroller: Scroller = new Scroller();
  private readonly originalHeight: number = this.headerHeight;
  private readonly maxStretch: number = 500 // 最大拉伸高度
  private delta: number = 20;

  build() {
    Column() {
      PageScroll({
        scroller: this.scroller,
        items: this.items,
        headerView: () => {
          this.headerView()
        },
        pageBuild: listPage,
        pageConfig: {
          tabConfig: {
            backgroundColor: '#ff84b4e0',
            tabHeight: 30
          }
        },
        onDidScroll: () => {
          this.handleScroll();
        }
      })
    }
  }

  @Builder
  headerView() {
    Column() {
      Image('https://img0.baidu.com/it/u=3607865720,773719330&fm=253&fmt=auto&app=120&f=JPEG?w=500&h=750')
        .width('100%')
        .height(this.headerHeight + this.delta)
        .objectFit(ImageFit.Cover)
        .translate({ y: this.offsetY < 0 ? this.headerTranslateY - this.delta : undefined })
    }
    .width('100%')
    .height(this.headerContainerHeight)
    .clip(false)
  }

  @State offsetY: number = 0;
  private handleScroll() {
    this.offsetY = this.scroller.currentOffset().yOffset;

    // 下拉时拉伸高度
    if (this.offsetY < 0) {
      const pullDistance = Math.abs(this.offsetY);
      this.headerHeight = this.originalHeight + Math.min(pullDistance, this.maxStretch);
    } else {
      this.headerHeight = this.originalHeight;
    }

    // 吸顶效果：图片向上平移
    // 当滚动超过图片原始高度时，图片完全移出视线
    this.headerTranslateY = Math.min(this.offsetY, this.originalHeight);

    // 头部容器高度始终不变，确保下拉空间
    this.headerContainerHeight = this.originalHeight;
  }
}