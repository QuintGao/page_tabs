import { PageTabs, TabItem } from "@quint/page_tabs"
import { page } from "../pagescroll/SubPageView"

@Entry
@ComponentV2
export struct TitleImagePage {
  items: TabItem[] = [
    {
      title: '推荐',
      image: 'https://q0.itc.cn/q_70/images03/20241118/88d97870a8664838bc92463fbc06b849.gif',
      imageWidth: 20,
      imageHeight: 20,
      imagePosition: 'right'
    },
    {
      image: $r('app.media.app_icon'),
      imageWidth: 30,
      imageHeight: 30
    },
    {
      title: '直播',
      image: 'https://img2.baidu.com/it/u=1812119564,3941093506&fm=253&fmt=auto&app=138&f=JPEG?w=500&h=539',
      imageWidth: 20,
      imageHeight: 20
    },
    {
      'title': '同城',
      image: 'https://img2.baidu.com/it/u=2577134646,737638296&fm=253&fmt=auto&app=138&f=JPEG?w=300&h=300',
      imageWidth: 16,
      imageHeight: 16,
      imagePosition: 'top'
    },
    {
      image: 'https://img1.baidu.com/it/u=1274536367,2858806322&fm=253&fmt=auto&app=138&f=JPEG?w=500&h=501',
      imageWidth: 30,
      imageHeight: 30
    },
    {
      title: '教育',
      image: 'https://img0.baidu.com/it/u=2864706542,2917157997&fm=253&fmt=auto&app=138&f=JPEG?w=500&h=500',
      imageWidth: 16,
      imageHeight: 16,
      imagePosition: 'bottom'
    }
  ]

  build() {
    Column() {
      PageTabs({
        items: this.items,
        pageBuild: page,
        pageConfig: {
          tabConfig: {
            backgroundColor: '#ff84b4e0',
            tabHeight: 60,
            verticalAlign: VerticalAlign.Center,
            tabMargin: 30
          }
        }
      })
    }
  }
}