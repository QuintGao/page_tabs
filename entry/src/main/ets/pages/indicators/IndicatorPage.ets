import { NavBar } from '../../NavBar/NavBar';
import { TitleItem } from '../../model/TitleItem';

@Entry
@Component
struct IndicatorPage {
  titleList: TitleItem[] = [
    {
      title: '宽度固定',
      path: 'pages/indicators/IndicatorWidthPage',
      data: 0
    },
    {
      title: '宽度跟随标签',
      path: 'pages/indicators/IndicatorWidthPage',
      data: 1
    },
    {
      title: '颜色',
      path: 'pages/indicators/IndicatorColorPage'
    },
    {
      title: '图片',
      path: 'pages/indicators/IndicatorImagePage'
    },
    {
      title: '自定义',
      path: 'pages/indicators/IndicatorCustomPage'
    }
  ]

  build() {
    Column() {
      NavBar({ title: '指示器样式', showBack: true })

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