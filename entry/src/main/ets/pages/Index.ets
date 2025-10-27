import { NavBar } from '../NavBar/NavBar';
import { TitleItem } from '../model/TitleItem';
import { router } from '@kit.ArkUI';
import { it } from '@ohos/hypium';

@Entry
@Component
struct Index {
  titleList: TitleItem[] = [
    {
      title: '标签样式',
      path: 'pages/tabs/TabPage'
    },
    {
      title: '指示器样式',
      path: 'pages/indicators/IndicatorPage'
    },
    {
      title: '背景',
      path: 'pages/background/BackgroundPage'
    },
    {
      title: 'PageScroll',
      path: 'pages/pagescroll/PageScrollPage'
    },
    // {
    //   title: '标签样式-文字+图片',
    //   path: 'pages/Custom/TitleImagePage'
    // },
    // {
    //   title: '标签样式-均分',
    //   path: 'pages/Custom/AverageTitlePage'
    // },
    // {
    //   title: '标签样式-文字+图片',
    //   path: 'pages/Custom/TitleImagePage'
    // },
    // {
    //   title: '指示器样式-图片',
    //   path: ''
    // },
    // {
    //   title: '指示器样式-颜色',
    //   path: ''
    // },
    // {
    //   title: '指示器样式-与标签等宽',
    //   path: ''
    // }
  ]

  build() {
    Column() {
      NavBar({ title: 'PageTabs', showBack: false })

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
          title: item.title
        }
      })
    })
    .justifyContent(FlexAlign.Center)
    .width('100%')
    .height(80)
    .padding(10)
  }
}