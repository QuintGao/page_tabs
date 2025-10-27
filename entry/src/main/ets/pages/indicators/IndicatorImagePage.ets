import { Indicator, PageTabs, TabItem } from "@quint/page_tabs"
import { page } from "../pagescroll/SubPageView"

@Entry
@Component
struct IndicatorImagePage {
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
    image: 'https://q0.itc.cn/q_70/images03/20241118/88d97870a8664838bc92463fbc06b849.gif',
    width: 20,
    height: 20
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
}

export { IndicatorImagePage }