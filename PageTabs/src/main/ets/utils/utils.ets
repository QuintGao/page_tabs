interface RgbaColor {
  red: number
  green: number
  blue: number
  alpha: number
}

export class utils {
  // 获取值，如果第一个值不为undefined或null，则使用第一个值，否则使用默认值
  static getValue<T>(value?: T, defaultValue?: T): T {
    if (value !== undefined && value !== null) {
      return value!
    }
    return defaultValue!
  }

  // 根据rgba插值，获取颜色
  static interpolationColor(from: ResourceColor, to: ResourceColor, percent: number): string {
    let fromColor = utils.getRgbaColor(from);
    let toColor = utils.getRgbaColor(to);
    let red = Math.round(utils.interpolation(fromColor.red, toColor.red, percent));
    let green = Math.round(utils.interpolation(fromColor.green, toColor.green, percent));
    let blue = Math.round(utils.interpolation(fromColor.blue, toColor.blue, percent));
    let alpha = Number(utils.interpolation(fromColor.alpha, toColor.alpha, percent).toFixed(2));
    return `rgba(${red}, ${green}, ${blue}, ${alpha})`;
  }

  // 计算插值
  static interpolation(from: number, to: number, percent: number): number {
    percent = Math.max(0, Math.min(1, percent));
    return from + (to - from) * percent;
  }

  // 根据resourceColor获取rgbaColor
  static getRgbaColor(color: ResourceColor) {
    let hex = utils.getHex(color);
    return utils.hexToRgbaColor(hex);
  }

  // 根据resourceColor获取hex颜色值
  static getHex(color: ResourceColor): string {
    let colorStr = '';
    if (typeof color === 'number') { // number类型
      colorStr = `#${(color as number).toString(16).padStart(6, '0')}`;
    } else if (typeof color === 'string') { // string类型或Color类型
      if ((color as string).startsWith('#')) {
        colorStr = color
      } else {
        colorStr = utils.rgbaToHex(color)
      }
    } else { // Resource类型
      let newColor = color as Resource;
      colorStr = `#${getContext(utils).resourceManager.getColorSync(newColor).toString(16).padStart(6, '')}`;
    }
    return colorStr
  }

  // hex转RgbaColor
  static hexToRgbaColor(hex: string): RgbaColor {
    // 初始化
    let rgbaColor: RgbaColor = { red: 0, green: 0, blue: 0, alpha: 1 }
    // 去除#号
    let excludePrefix = hex.replace('#', '')
    // hex值的长度
    let hexLength = excludePrefix.length
    // hex的格式 #rgb，#rrggbb，#ffrrggbb（经测试鸿蒙的8为alpha在前面，即ff）
    if (hex.startsWith('#') && (hexLength === 3 || hexLength === 6 || hexLength === 8)) {
      let hexArr: string[] = []
      // 针对不同格式分别处理
      switch (hexLength) {
        case 3:
          excludePrefix.split('').forEach((item, index) => {
            let number = parseInt(item.repeat(2), 16)
            if (index === 0) {
              rgbaColor.red = number
            } else if (index === 1) {
              rgbaColor.green = number
            } else if (index === 2) {
              rgbaColor.blue = number
            }
          })
          rgbaColor.alpha = 1
          break
        case 6:
          for (let i = 0; i < 3; i++) {
            hexArr.push(excludePrefix.slice(i * 2, i * 2 + 2))
          }
          hexArr.forEach((item, index) => {
            let number = parseInt(item, 16)
            if (index === 0) {
              rgbaColor.red = number
            } else if (index === 1) {
              rgbaColor.green = number
            } else if (index === 2) {
              rgbaColor.blue = number
            }
          })
          rgbaColor.alpha = 1
          break
        case 8:
          for (let i = 0; i < 4; i++) {
            hexArr.push(excludePrefix.slice(i * 2, i * 2 + 2));
          }
          hexArr.forEach((item, index) => {
            let number = parseInt(item, 16);
            if (index === 0) {
              // alpha取值[0，1]所以做下处理
              rgbaColor.alpha = Number((number / 255).toFixed(2))
            } else if (index === 1) {
              rgbaColor.red = number
            } else if (index === 2) {
              rgbaColor.green = number
            } else if (index === 3) {
              rgbaColor.blue = number
            }
          })
          break
      }
    }
    return rgbaColor
  }

  // rgba转hex
  static rgbaToHex(rgbaStr: string): string {
    // 匹配逗号分割的数字，join('.')是为了处理小数
    let rgbaArr = rgbaStr.split(',').map(item => item.match(/\d+/g)!.join('.'))
    // 最终的hex字符串
    let hexStr = '#'
    // 判断是否是正确的格式
    if (rgbaArr.length === 3 || rgbaArr.length === 4) {
      hexStr += rgbaArr.map((item, index) => {
        // 如果r、g、b任何一个是0，转成16进制后把0重复两遍
        let str: string = index < 3 ? Math.floor(Number(item)).toString(16) : Math.floor(Number(item) * 255).toString(16)
        return str.length === 1 ? str.repeat(2) : str
      })
        .join('')
      return hexStr
    } else {
      // 格式不正确
      return ''
    }
  }
}