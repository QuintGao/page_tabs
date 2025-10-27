import { PageScroll, TabItem } from "@quint/page_tabs";
import { listPage } from "./SubListView";

@Entry
@Component
export struct PageScrollView {
  items: TabItem[] = [
    {
      title: '作品'
    },
    {
      title: '收藏'
    },
    {
      title: '关注'
    }
  ]
  list: string[] = ["1", '2', '3', '4', '5', '7', '8', '9', '10']

  @State isRefreshing: boolean = false;

  build() {
    Column() {
      Refresh({ refreshing: $$this.isRefreshing }) {
        PageScroll({
          items: this.items,
          headerView: () => {
            this.headerView()
          },
          pageBuild: listPage,
          pageConfig: {
            tabConfig: {
              backgroundColor: '#ff84b4e0',
              tabHeight: 30
            }
          }
        })
      }
      .onRefreshing(() => {

      })
      .onStateChange((state) => {
        if (state === RefreshStatus.Refresh) {
          this.isRefreshing = true;
          setTimeout(() => {
            this.isRefreshing = false;
          }, 3000);
        }
      })
    }
  }

  @Builder
  headerView() {
    Column() {
      Image('https://img0.baidu.com/it/u=3607865720,773719330&fm=253&fmt=auto&app=120&f=JPEG?w=500&h=750')
        .width('100%')
        .height(160)
        .objectFit(ImageFit.Cover)
    }
  }
}