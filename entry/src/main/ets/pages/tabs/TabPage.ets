import { NavBar } from '../../NavBar/NavBar';
import { TitleItem } from '../../model/TitleItem';

@Entry
@Component
struct TagPage {
  titleList: TitleItem[] = [
    {
      title: '文字',
      path: 'pages/tabs/TitlePage'
    },
    {
      title: '图片',
      path: 'pages/tabs/ImagePage'
    },
    {
      title: '图文混合',
      path: 'pages/tabs/TitleImagePage'
    },
    {
      title: '标签均分',
      path: 'pages/tabs/TitleAveragePage'
    },
  {
    title: '标签覆盖列表',
    path: 'pages/tabs/TitleOverlayPage'
  },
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
      NavBar({ title: '标签样式', showBack: true })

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