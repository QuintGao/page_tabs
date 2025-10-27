import { PageController, PageListener, PageTabs, TabItem } from "@quint/page_tabs"
import { page } from "../pagescroll/SubPageView"

@Entry
@ComponentV2
export struct BackgroundCustomColorPage {
  items: TabItem[] = [
    { title: '推荐' }, { title: '关注' }, { title: '直播' }, { title: '短视频' }
  ]

  images: string[] = [
    'https://img0.baidu.com/it/u=379288279,2232468060&fm=253&fmt=auto&app=138&f=JPEG?w=970&h=500',
    'https://img2.baidu.com/it/u=3241768272,798040777&fm=253&fmt=auto&app=120&f=JPEG?w=1200&h=675',
    'https://img1.baidu.com/it/u=635047169,3587060193&fm=253&fmt=auto&app=138&f=JPEG?w=760&h=380',
    'https://img2.baidu.com/it/u=1845457862,2372173929&fm=253&fmt=auto&app=138&f=JPEG?w=478&h=285'
  ]

  private controller: PageController = new PageController();
  private listener: PageListener = new PageListener();

  aboutToAppear(): void {
    this.listener.addOnScrollListener(this.onScroll);
    this.listener.addOnIndexChangeListener(this.onIndexChange);
  }

  aboutToDisappear(): void {
    this.listener.removeOnScrollListener(this.onScroll);
    this.listener.removeOnIndexChangeListener(this.onIndexChange);
  }

  @Local image: string = ''

  onScroll = (from: number, to: number, ratio: number) => {
    if (ratio >= 0.5) {
      this.image = this.images[to];
    }
  }

  onIndexChange = (index: number) => {
    this.image = this.images[index];
  }

  build() {
    Column() {
      PageTabs({
        controller: this.controller,
        listener: this.listener,
        items: this.items,
        pageBuild: page,
        pageConfig: {
          tabConfig: {
            backgroundBuilder: () => {
              this.Background()
            },
            tabHeight: 30,
            tabMargin: 30
          }
        }
      })
    }
  }

  @Builder
  Background() {
    Stack() {
      Image(this.image)
        .width('100%')
        .height('100%')
        .objectFit(ImageFit.Cover)
    }
    .width('100%')
    .height('100%')
  }
}