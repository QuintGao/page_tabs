import { PageTabs, TabItem } from "@quint/page_tabs"
import { page } from "../pagescroll/SubPageView"

@Entry
@Component
struct TitleOverlayPage {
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

  build() {
    Column() {
      PageTabs({
        items: this.items,
        pageBuild: page,
        pageConfig: {
          tabConfig: {
            backgroundColor: Color.Transparent,
            tabHeight: 30,
            tabMargin: 30,
            tabPosition: 'overlay',
            tabTopMargin: 40
          }
        }
      })
    }
  }
}

export { TitleOverlayPage }