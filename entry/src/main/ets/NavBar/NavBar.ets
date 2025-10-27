import { router } from "@kit.ArkUI"

@Component
export struct NavBar {
  @State title: string = ''
  @State showBack: boolean = true
  @BuilderParam rightBuilder: () => void;

  build() {
    Stack({ alignContent: Alignment.Start }) {
      Row() {
        Text(this.title)
          .fontSize(18)
          .fontColor(Color.White)
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
          .margin({ left: 35, right: 15 })
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
      }
      .justifyContent(FlexAlign.Center)
      .width('100%')

      Row() {
        Image($r('app.media.back'))
          .width(20)
          .height(20)
          .fillColor(Color.White)
          .margin({ left: 10 })
          .onClick(() => {
            this.getUIContext().getRouter().back();
          })
          .visibility(this.showBack ? Visibility.Visible : Visibility.Hidden)

        Stack() {
          if (this.rightBuilder) {
            this.rightBuilder()
          }
        }
        .margin({ right: 10 })
      }
      .justifyContent(FlexAlign.SpaceBetween)
      .alignItems(VerticalAlign.Center)
      .width('100%')
      .height('100%')
    }
    .width('100%')
    .height(44)
    .backgroundColor('#ff84b4e0')
  }
}