import { Indicator, PageTabs, TabItem } from "@quint/page_tabs"
import { page } from "../pagescroll/SubPageView"

@Entry
@Component
export struct BackgroundImagePage {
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
            backgroundImage: 'https://img1.baidu.com/it/u=2254262854,3249079237&fm=253&fmt=auto&app=138&f=JPEG?w=889&h=500',
            tabHeight: 30,
            tabMargin: 30
          }
        }
      })
    }
  }
}