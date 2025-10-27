import { PageController, PageTabs, TabConfig, TabItem } from "@quint/page_tabs"
import { NavBar } from "../../NavBar/NavBar"
import { page } from "../pagescroll/SubPageView"

@Entry
@ComponentV2
export struct TitleAveragePage {

  private controller: PageController = new PageController();

  items: TabItem[] = [
    {
      title: '作品'
    },
    {
      title: '喜欢'
    },
    {
      title: '收藏'
    }
  ]

  @Local tabConfig: TabConfig = {
    backgroundColor: '#ff84b4e0',
    tabHeight: 30,
    tabMargin: 30,
    isAverageTab: true,
    horizontalAlign: HorizontalAlign.Center
  }

  @Local alignText: string = '中';

  build() {
    Column() {
      NavBar({
        title: '标签均分',
        rightBuilder: () => {
          this.rightItem()
        }
      })

      PageTabs({
        controller: this.controller,
        items: this.items,
        pageBuild: page,
        pageConfig: {
          tabConfig: this.tabConfig
        }
      })
    }
  }

  @Builder
  rightItem() {
    Row({ space: 20 }) {
      Text('切换')
        .fontSize(15)
        .fontColor(Color.Black)
        .onClick(() => {
          if (this.controller.currentIndex == 0) {
            this.controller.changeTo(1);
          } else {
            this.controller.changeTo(0);
          }
        })

      Text(`居${this.alignText}`)
        .fontSize(15)
        .fontColor(Color.Black)
        .onClick(() => {
          if (this.tabConfig.horizontalAlign == HorizontalAlign.Start) {
            this.tabConfig.horizontalAlign = HorizontalAlign.Center;
          } else if (this.tabConfig.horizontalAlign == HorizontalAlign.Center) {
            this.tabConfig.horizontalAlign = HorizontalAlign.End;
          } else if (this.tabConfig.horizontalAlign == HorizontalAlign.End) {
            this.tabConfig.horizontalAlign = HorizontalAlign.Start;
          }
          this.controller.refreshConfig();
          this.getHorText();
        })

      Text(this.tabConfig.isAverageTab ? '不均分' : '均分')
        .fontSize(15)
        .fontColor(Color.Black)
        .onClick(() => {
          this.tabConfig.isAverageTab = !this.tabConfig.isAverageTab;
          this.controller.refreshConfig();
        })
    }
  }

  getHorText() {
    if (this.tabConfig.horizontalAlign) {
      switch (this.tabConfig.horizontalAlign) {
        case HorizontalAlign.Start: this.alignText = '左'; break;
        case HorizontalAlign.Center: this.alignText = '中'; break;
        case HorizontalAlign.End: this.alignText = '右'; break;
      }
    } else {
      this.alignText = '中';
    }
  }
}