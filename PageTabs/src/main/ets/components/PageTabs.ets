import { TabItem } from "../model/TabItem"
import { PageBuildCallback, PageController } from "../controller/PageController";
import { PageConfig } from "../model/PageConfig";
import { contentView, tabView } from "../view/PageViews";
import { utils } from "../utils/utils";
import { PageListener } from "../controller/PageListener";

@ComponentV2
export struct PageTabs {
  // 控制器
  @Param controller: PageController = new PageController();
  // 监听器
  @Param listener: PageListener = new PageListener();
  // 数据源
  @Param items: TabItem[] = [];
  // 配置
  @Param pageConfig: PageConfig = {};
  // 子页面
  @BuilderParam pageBuild: PageBuildCallback;

  aboutToAppear(): void {
    this.controller.init(this.getUIContext(), this.items, this.pageConfig);
    this.controller.listener = this.listener;
  }

  build() {
    if (this.tabPosition() === 'overlay') {
      Stack({ alignContent: Alignment.Top }) {
        // 内容页
        contentView(this.controller, this.pageBuild)
        // 标签栏
        tabView(this.controller)
      }
    } else {
      Column() {
        if (this.tabPosition() === 'top') {
          // 标签栏
          tabView(this.controller)
          // 内容页
          contentView(this.controller, this.pageBuild)
        } else {
          // 内容页
          contentView(this.controller, this.pageBuild)
          // 标签栏
          tabView(this.controller)
        }
      }
      .width('100%')
      .height('100%')
    }
  }

  tabPosition() {
    return utils.getValue(this.controller.config.tabPosition, 'top');
  }
}