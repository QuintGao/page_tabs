import { PageController, PageHoverCallback, PageListener, TabItem } from "@quint/page_tabs";

@Builder
export function listPage(item: TabItem, index: number, controller?: PageController) {
  SubListView({
    controller: controller,
    item: item,
    index: index
  })
}

@ComponentV2
export struct SubListView {
  @Param controller?: PageController = undefined;
  @Param item?: TabItem = undefined;
  @Param index: number = 0;

  aboutToAppear(): void {
    this.controller?.listener?.addOnHoverChangeListener(this.onHoverChange);
  }

  aboutToDisappear(): void {
    this.controller?.listener?.removeOnHoverChangeListener(this.onHoverChange);
  }

  onHoverChange: PageHoverCallback = (isHover: boolean) => {
    if (isHover == false) {
      this.scroller.scrollTo({ xOffset: 0, yOffset: 0 });
    }
  }

  list: string[] = ["1", '2', '3', '4', '5', '7', '8', '9', '10']
  private scroller: Scroller = new Scroller();

  @Local isRefreshing: boolean = false;

  build() {
    Refresh({ refreshing: $$this.isRefreshing }) {
      Column() {
        List({ scroller: this.scroller }) {
          ForEach(this.list, (item: string) => {
            ListItem() {
              Text(item)
                .fontSize(20)
                .fontColor(Color.White)
                .textAlign(TextAlign.Center)
            }
            .alignSelf(ItemAlign.Center)
            .backgroundColor(this.getRandomColor())
            .width('100%')
            .height('120')
          }, (item: string) => item)
        }
        .nestedScroll({
          scrollForward: NestedScrollMode.PARENT_FIRST,
          scrollBackward: NestedScrollMode.SELF_FIRST
        })
      }
      .backgroundColor(Color.White)
      .width('100%')
      .height('100%')
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
    }
    .onStateChange((state) => {
      if (state === RefreshStatus.Refresh) {
        this.isRefreshing = true;
        setTimeout(() => {
          this.isRefreshing = false;
        }, 3000);
      }
    })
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