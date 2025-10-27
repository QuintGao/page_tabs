import { NavBar } from '../../NavBar/NavBar';
import { TitleItem } from '../../model/TitleItem';

@Entry
@Component
struct BackgroundPage {
  titleList: TitleItem[] = [
    {
      title: '颜色',
      path: 'pages/background/BackgroundColorPage',
      data: 0
    },
    {
      title: '图片',
      path: 'pages/background/BackgroundImagePage',
      data: 1
    },
    {
      title: '自定义-背景色渐变',
      path: 'pages/background/BackgroundCustomColorPage'
    },
    {
      title: '自定义-背景图片切换',
      path: 'pages/background/BackgroundCustomImagePage'
    }
  ]

  build() {
    Column() {
      NavBar({ title: '背景样式', showBack: true })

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