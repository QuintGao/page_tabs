import { Indicator, PageTabs, TabItem } from "@quint/page_tabs"
import { page } from "../pagescroll/SubPageView"

@Entry
@Component
export struct BackgroundColorPage {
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

  aboutToAppear(): void {

  }

  build() {
    Column() {
      PageTabs({
        items: this.items,
        pageBuild: page,
        pageConfig: {
          tabConfig: {
            backgroundColor: '#889988',
            tabHeight: 30,
            tabMargin: 30
          }
        }
      })
    }
  }
}