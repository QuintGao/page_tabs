import { NavBar } from '../../NavBar/NavBar';
import { TitleItem } from '../../model/TitleItem';

@Entry
@Component
struct PageScrollPage {
  titleList: TitleItem[] = [
    {
      title: '仿微博',
      path: 'pages/pagescroll/WeiboPage',
      data: 0
    },
    {
      title: '主页刷新',
      path: 'pages/pagescroll/MainRefreshPage',
      data: 1
    },
    {
      title: '列表刷新',
      path: 'pages/pagescroll/ListRefreshPage'
    },
    // {
    //   title: '自定义-背景图片切换',
    //   path: 'pages/pagescroll/BackgroundCustomImagePage'
    // }
  ]

  build() {
    Column() {
      NavBar({ title: 'PageScroll', showBack: true })

      List() {
        ForEach(this.titleList, (item: TitleItem) => {
          ListItem() {
            this.itemView(item)
          }
        })
      }
    }
  }

  @Builder
  itemView(item: TitleItem) {
    Row() {
      Text(item.title)
        .fontSize(18)
        .fontColor(Color.Red)
        .layoutWeight(1)
        .height("100%")
        .backgroundColor(Color.Pink)
        .borderRadius(5)
        .textAlign(TextAlign.Center)
    }
    .onClick(() => {
      this.getUIContext().getRouter().pushUrl({
        url: item.path,
        params: {
          title: item.title,
          data: item.data
        }
      })
    })
    .justifyContent(FlexAlign.Center)
    .width('100%')
    .height(80)
    .padding(10)
  }
}