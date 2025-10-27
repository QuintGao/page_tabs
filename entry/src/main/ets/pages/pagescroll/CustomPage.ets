import { NavBar } from '../../NavBar/NavBar';
import { TitleItem } from '../../model/TitleItem';

@Entry
@Component
struct CustomPage {
  titleList: TitleItem[] = [
    {
      title: '背景渐变',
      path: 'pages/Custom/BackgroundPage'
    },
    {
      title: '个人主页',
      path: 'pages/Custom/PageScrollView'
    }
  ]

  build() {
    Column() {
      NavBar({ title: '其他样式', showBack: true })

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