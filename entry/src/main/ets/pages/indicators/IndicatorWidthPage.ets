import { Indicator, PageTabs, TabItem } from "@quint/page_tabs"
import { page } from "../pagescroll/SubPageView"

@Entry
@Component
struct IndicatorWidthPage {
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

  }

  aboutToAppear(): void {
    let params = this.getUIContext().getRouter().getParams() as Record<string, Object>;
    let data = params['data'] as number;
    if (data == 0) {
      this.indicator.width = 20;
    } else {
      this.indicator.width = undefined;
    }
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
}

export { IndicatorWidthPage }