import { PageController, PageListener, PageTabs, TabItem } from "@quint/page_tabs"
import { utils } from "@quint/page_tabs/src/main/ets/utils/utils";
import { page } from "../pagescroll/SubPageView"

@Entry
@ComponentV2
export struct BackgroundCustomColorPage {
  items: TabItem[] = [
    {
      title: '推荐'
    },
    {
      title: '关注'
    },
    {
      title: '直播'
    },
    {
      title: '短视频'
    }
  ]

  colors: ResourceColor[] = [
    '#ffff00ff',
    '#ff00ff00',
    '#ff0000ff',
    '#ffffff00'
  ]

  private controller: PageController = new PageController();
  private listener: PageListener = new PageListener();

  aboutToAppear(): void {
    this.listener.addOnScrollListener(this.onScroll);
    this.listener.addOnIndexChangeListener(this.onIndexChange);
    this.bgColor = this.colors[0];
  }

  aboutToDisappear(): void {
    this.listener.removeOnScrollListener(this.onScroll);
    this.listener.removeOnIndexChangeListener(this.onIndexChange);
  }

  @Local bgColor: ResourceColor = ''
  onScroll = (from: number, to: number, ratio: number) => {
    const fromColor = this.colors[from];
    const toColor = this.colors[to];

    this.bgColor = utils.interpolationColor(fromColor, toColor, ratio);
    // console.log('this.bgColor===', this.bgColor);
    // if (from === this.controller.currentIndex) {
    //   this.bgColor = utils.interpolationColor(fromColor, toColor, ratio);
    // } else {
    //   this.bgColor = utils.interpolationColor(toColor, fromColor, 1- ratio);
    // }
  }

  onIndexChange = (index: number, isEnd: boolean) => {
    if (isEnd) {
      this.bgColor = this.colors[index];
    }
  }

  build() {
    Column() {
      PageTabs({
        controller: this.controller,
        listener: this.listener,
        items: this.items,
        pageBuild: page,
        pageConfig: {
          tabConfig: {
            backgroundBuilder: () => {
              this.Background()
            },
            tabHeight: 30,
            tabMargin: 30
          }
        }
      })
    }
  }

  @Builder
  Background() {
    // Row()
    //   .width('100%')
    //   .height('100%')
    //   .backgroundColor(Color.Transparent)
    //   .linearGradient({
    //     colors: [['#FAD0C4', 0], ['#FFD1FF', 1]],
    //     direction: GradientDirection.Right
    //   })
    Blank()
      .width('100%')
      .height('100%')
      .backgroundColor(this.bgColor)
  }
}