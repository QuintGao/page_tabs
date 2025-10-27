# page_tabs

#### 介绍

PageTabs是一个自定义Tabs标签栏分页组件

PageScroll是一个支持Header，标签悬停的分页组件

#### 特性
 * 标签支持文字、图片、图文混合等多种样式
 * 标签支持文字大小、图片大小缩放，文字颜色渐变
 * 标签背景支持颜色、图片、自定义Builder
 * 标签支持设置左右间距
 * 指示器支持设置颜色、图片、自定义Builder等
 * 支持页面滑动与指示器联动

#### 安装教程

方法一：在Terminal窗口中，执行如下命令安装三方包，DevEco Studio会自动在工程的oh-package.json5中自动添加三方包依赖。

**建议：在使用的模块路径下进行执行命令。**
```
ohpm install @quint/page_tabs

```
方法二：在工程的oh-package.json5中设置三方包依赖，配置示例如下：
```
"dependencies": { "@quint/page_tabs": "^1.0.0" }
```


#### 使用示例

##### 1、创建TabItem数组
```
items: TabItem[] = [
    {
      title: '推荐'
    },
    {
      title: '关注'
    },
    {
      title: '直播'
    },
    {
      title: '短视频'
    }
  ]
```
##### 2、添加PageTabs
```
build() {
    Column() {
      PageTabs({
        items: this.items,
        pageBuild: (index) => {
          this.page(index)
        },
        config: {
          backgroundColor: '#ff84b4e0',
          tabHeight: 30
        }
      })
    }
  }
```

#### 配置说明

##### 1、标签item配置
<table>
  <tr>
    <th style="width: 200px; text-align: center;">属性</th>
    <th style="width: 400px; text-align: center;">说明</th>
  </tr>
  <tr>
    <td style="text-align: center;"><b>title</b></td>
    <td style="text-align: center;">标题</td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>titleWidth</b></td>
    <td style="text-align: center;">标题宽度</td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>titleHeight</b></td>
    <td style="text-align: center;">标题高度</td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>image</b></td>
    <td style="text-align: center;">图片</td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>imageWidth</b></td>
    <td style="text-align: center;">图片宽度</td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>imageHeight</b></td>
    <td style="text-align: center;">图片高度</td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>imagePosition</b></td>
    <td style="text-align: center;">图片相对标题的位置（上下左右）</td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>margin</b></td>
    <td style="text-align: center;">图片与标题的间距</td>
  </tr>
</table>

##### 2、标签配置
<table>
  <tr>
    <th style="width: 200px; text-align: center;">说明</th>
    <th style="width: 400px; text-align: center;">效果图</th>
  </tr>
  <tr><td style="text-align: center;"><b>normalFont</b></td><td style="text-align: center;">默认字体</td></tr>
  <tr><td style="text-align: center;"><b>selectFont</b></td><td style="text-align: center;">选中字体</td></tr>
  <tr><td style="text-align: center;"><b>normalColor</b></td><td style="text-align: center;">默认颜色</td></tr>
  <tr><td style="text-align: center;"><b>selectColor</b></td><td style="text-align: center;">选中颜色</td></tr>
  <tr><td style="text-align: center;"><b>backgroundColor</b></td><td style="text-align: center;">标签+指示器整体背景颜色</td></tr>
  <tr><td style="text-align: center;"><b>backgroundImage</b></td><td style="text-align: center;">标签+指示器整体背景图片</td></tr>
  <tr><td style="text-align: center;"><b>backgroundBuilder</b></td><td style="text-align: center;">标签+指示器整体自定义背景组件</td></tr>
  <tr><td style="text-align: center;"><b>contentLeft</b></td><td style="text-align: center;">标签整体左边距</td></tr>
  <tr><td style="text-align: center;"><b>contentRight</b></td><td style="text-align: center;">标签整体右边距</td></tr>
  <tr><td style="text-align: center;"><b>tabMargin</b></td><td style="text-align: center;">标签间距</td></tr>
  <tr><td style="text-align: center;"><b>tabHeight</b></td><td style="text-align: center;">标签整体高度</td></tr>
  <tr><td style="text-align: center;"><b>horizontalAlign</b></td><td style="text-align: center;">标签水平对齐方式</td></tr>
  <tr><td style="text-align: center;"><b>verticalAlign</b></td><td style="text-align: center;">标签垂直对齐方式</td></tr>
  <tr><td style="text-align: center;"><b>isImageScale</b></td><td style="text-align: center;">是否开启图片缩放</td></tr>
  <tr><td style="text-align: center;"><b>imageScale</b></td><td style="text-align: center;">图片缩放比例</td></tr>
  <tr><td style="text-align: center;"><b>isSizeScale</b></td><td style="text-align: center;">是否开启字体大小缩放</td></tr>
  <tr><td style="text-align: center;"><b>isColorGradient</b></td><td style="text-align: center;">是否开启文字颜色渐变</td></tr>
  <tr><td style="text-align: center;"><b>isAverageTab</b></td><td style="text-align: center;">标签数量较少时是否均分</td></tr>
</table>

##### 3、指示器配置
<table>
  <tr>
    <th style="width: 200px; text-align: center;">属性</th>
    <th style="width: 400px; text-align: center;">说明</th>
  </tr>
  <tr><td style="text-align: center;"><b>image</b></td><td style="text-align: center;">图片</td></tr>
  <tr><td style="text-align: center;"><b>color</b></td><td style="text-align: center;">颜色</td></tr>
  <tr><td style="text-align: center;"><b>width</b></td><td style="text-align: center;">宽度</td></tr>
  <tr><td style="text-align: center;"><b>height</b></td><td style="text-align: center;">高度</td></tr>
  <tr><td style="text-align: center;"><b>radius</b></td><td style="text-align: center;">圆角</td></tr>
  <tr><td style="text-align: center;"><b>margin</b></td><td style="text-align: center;">距离标签间距</td></tr>
</table>

##### 4、其他配置
<table>
  <tr>
    <th style="width: 200px; text-align: center;">属性</th>
    <th style="width: 400px; text-align: center;">说明</th>
  </tr>
  <tr>
    <td style="text-align: center;"><b>defaultIndex</b></td>
    <td style="text-align: center;">默认索引</td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>cacheCount</b></td>
    <td style="text-align: center;">缓存页面数量</td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>controller</b></td>
    <td style="text-align: center;">控制器</td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>listener</b></td>
    <td style="text-align: center;">监听器</td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>pageBuild</b></td>
    <td style="text-align: center;">子页面Build</td>
  </tr>
</table>

#### 效果图

##### 1、标签样式
<table>
  <tr>
    <th style="width: 200px; text-align: center;">说明</th>
    <th style="width: 400px; text-align: center;">效果图</th>
  </tr>
  <tr>
    <td style="text-align: center;"><b>文本</b></td>
    <td style="text-align: center;"><img src="https://s1.img-e.com/20251022/68f8a2d648b5a.gif" width="360"/></td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>图片</b></td>
    <td style="text-align: center;"><img src="https://s1.img-e.com/20251022/68f8a2e980d22.gif" width="360"/></td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>图文混排</b></td>
    <td style="text-align: center;"><img src="https://s1.img-e.com/20251023/68f979d5e00fe.gif" width="360"/></td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>宽度均分</b></td>
    <td style="text-align: center;"><img src="https://s1.img-e.com/20251023/68f979e84ea44.gif" width="360"/></td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>标签覆盖列表</b></td>
    <td style="text-align: center;"><img src="https://s1.img-e.com/20251023/68f9ba200273d.gif" width="360"/></td>
  </tr>
</table>

##### 2、指示器样式
<table>
  <tr>
    <th style="width: 200px; text-align: center;">说明</th>
    <th style="width: 400px; text-align: center;">效果图</th>
  </tr>
  <tr>
    <td style="text-align: center;"><b>宽度固定</b></td>
    <td style="text-align: center;"><img src="https://s1.img-e.com/20251023/68f9808436dc7.gif" width="360"/></td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>宽度跟随</b></td>
    <td style="text-align: center;"><img src="https://s1.img-e.com/20251023/68f9808f08c2d.gif" width="360"/></td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>颜色</b></td>
    <td style="text-align: center;"><img src="https://s1.img-e.com/20251023/68f98099da848.gif" width="360"/></td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>图片</b></td>
    <td style="text-align: center;"><img src="https://s1.img-e.com/20251023/68f98099c8ff2.gif" width="360"/></td>
  </tr>
</table>

##### 3、背景
<table>
  <tr>
    <th style="width: 200px; text-align: center;">说明</th>
    <th style="width: 400px; text-align: center;">效果图</th>
  </tr>
  <tr>
    <td style="text-align: center;"><b>背景颜色</b></td>
    <td style="text-align: center;"><img src="https://s1.img-e.com/20251023/68f98091025e2.gif" width="360"/></td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>背景图片</b></td>
    <td style="text-align: center;"><img src="https://s1.img-e.com/20251023/68f980a512435.gif" width="360"/></td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>背景颜色渐变</b></td>
    <td style="text-align: center;"><img src="https://s1.img-e.com/20251023/68f9808fc49a1.gif" width="360"/></td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>背景图片切换</b></td>
    <td style="text-align: center;"><img src="https://s1.img-e.com/20251023/68f980ad90c1e.gif" width="360"/></td>
  </tr>
</table>

##### 4、PageScroll
<table>
  <tr>
    <th style="width: 200px; text-align: center;">说明</th>
    <th style="width: 400px; text-align: center;">效果图</th>
  </tr>
  <tr>
    <td style="text-align: center;"><b>仿微博</b></td>
    <td style="text-align: center;"><img src="https://s1.img-e.com/20251023/68f980a445c8f.gif" width="360"/></td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>主页刷新</b></td>
    <td style="text-align: center;"><img src="https://s1.img-e.com/20251023/68f9808449de4.gif" width="360"/></td>
  </tr>
  <tr>
    <td style="text-align: center;"><b>列表刷新</b></td>
    <td style="text-align: center;"><img src="https://s1.img-e.com/20251023/68f980844f5e7.gif" width="360"/></td>
  </tr>
</table>