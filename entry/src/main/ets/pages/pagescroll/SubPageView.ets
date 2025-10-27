import { PageController, TabItem } from "@quint/page_tabs";

@Builder
export function page(item: TabItem, index: number, controller?: PageController) {
  SubPageView({
    item: item,
    index: index
  })
}

@ComponentV2
export struct SubPageView {
  @Param item?: TabItem = undefined;
  @Param index: number = 0;

  build() {
    Column() {
      Text(`${this.item?.title ?? '图片'}---${this.index}`)
        .fontSize(40)
    }
    .backgroundColor(this.getRandomColor())
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
  }

  getRandomColor() {
    const letters: string = '0123456789ABCDEF';
    let color = '#';
    for (let i = 0; i < 6; i++) {
      let item = Math.floor(Math.random() * 16);
      color += letters[item];
    }
    return color;
  }
}