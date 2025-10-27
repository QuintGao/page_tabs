import { Indicator, TabConfig } from "./TabItem";

export interface PageConfig {
  // tab配置
  tabConfig?: TabConfig;

  // 指示器配置
  indicator?: Indicator;

  // 默认索引，默认0
  defaultIndex?: number;

  // 缓存页面，默认2
  cacheCount?: number;
}