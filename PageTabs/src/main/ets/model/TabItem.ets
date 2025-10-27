import { image } from "@kit.ImageKit"

export type TabPosition = 'top' | 'bottom' | 'overlay';
export type ImagePosition = 'left' | 'right' | 'top' | 'bottom';

export interface TabItem {
  // 标题
  title?: string

  // 标题宽度，默认根据文字选中字体计算
  titleWidth?: number

  // 标题高度，默认根据文字选中字体计算
  titleHeight?: number

  // 图片
  image?: image.PixelMap | ResourceStr | DrawableDescriptor

  // 图片宽度，当image存在时生效，默认16
  imageWidth?: number

  // 图片高度，当image存在时生效，默认16
  imageHeight?: number

  // 图片相对标题的位置，默认left
  imagePosition?: ImagePosition

  // 图片与标题的间距，默认5
  margin?: number
}

// 标签栏配置
export interface TabConfig {
  // 默认字体，默认FontWeight.Normal 16
  normalFont?: Font

  // 选中字体，默认FontWeight.Bold 18
  selectFont?: Font

  // 默认颜色，默认Color.Black
  normalColor?: ResourceColor

  // 选中颜色, 默认Color.Red
  selectColor?: ResourceColor

  // 标签+指示器整体背景色，默认白色
  backgroundColor?: ResourceColor

  // 标签+指示器整体背景背景图片，默认undefined，优先级高于backgroundColor
  backgroundImage?: image.PixelMap | ResourceStr

  // 自定义背景
  backgroundBuilder?: VoidCallback;

  // 标签整体左边距，默认16
  contentLeft?: number

  // 标签整体右边距，默认16
  contentRight?: number

  // 标签间距，默认8
  tabMargin?: number

  // 标签整体高度，默认使用文字+tabMargin+图片最大高度
  tabHeight?: number

  // 标签水平对齐方式，默认center（标签整体的位置左、中、右）
  horizontalAlign?: HorizontalAlign

  // 标签垂直对齐方式，默认bottom
  verticalAlign?: VerticalAlign

  // 是否开启图片缩放，默认true
  isImageScale?: boolean

  // 图片缩放比例，默认1
  imageScale?: number

  // 是否开启字体大小缩放，默认true
  isSizeScale?: boolean

  // 是否开启文字颜色渐变，默认true
  isColorGradient?: boolean

  // 数量较少时是否均分标签，默认true
  isAverageTab?: boolean

  // 标签栏位置，默认top
  tabPosition?: TabPosition

  // tabPosition为overlay时，tab距离顶部的距离,默认0
  tabTopMargin?: number
}

// 指示器配置
export interface Indicator {
  // 图片，有限使用
  image?: image.PixelMap | ResourceStr | DrawableDescriptor

  // 颜色，无图片时生效，默认红色
  color?: ResourceColor

  // 宽度，为0或undefined时等于标签宽度
  width?: number

  // 高度，默认4
  height?: number

  // 圆角，默认height/2
  radius?: number

  // 距离标题间距，默认5
  margin?: number

  // 自定义Builder
  customBuilder?: VoidCallback;
}