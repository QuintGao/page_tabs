import { Indicator, PageTabs, TabItem } from "@quint/page_tabs"
import { page } from "../pagescroll/SubPageView"

@Entry
@Component
struct IndicatorCustomPage {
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
    },
    {
      title: '电视剧'
    },
    {
      title: '电影'
    },
    {
      title: '同城'
    },
    {
      title: '交友'
    },
  ]

  indicator: Indicator = {
    width: 10,
    height: 10,
    customBuilder: () => {
      this.customIndicator();
    }
  }

  aboutToAppear(): void {

  }

  build() {
    Column() {
      PageTabs({
        items: this.items,
        pageBuild: page,
        pageConfig: {
          tabConfig: {
            backgroundColor: '#ff84b4e0',
            tabHeight: 30,
            tabMargin: 30
          },
          indicator: this.indicator
        }
      })
    }
  }

  @Builder
  customIndicator() {
    Column()
      .width(10)
      .height(10)
      .borderRadius(5)
      .backgroundColor(Color.Red)
  }
}

export { IndicatorCustomPage }