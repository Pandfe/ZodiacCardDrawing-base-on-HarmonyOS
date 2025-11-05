interface ImageCount {
  url: string,
  count: number
}

@Entry
@Component
struct Index {
  @State randomIndex: number = 1
  @State imageCount: ImageCount[] = [
    { url: 'app.media.bg_00', count: 0 },
    { url: 'app.media.bg_01', count: 0 },
    { url: 'app.media.bg_02', count: 0 },
    { url: 'app.media.bg_03', count: 0 },
    { url: 'app.media.bg_04', count: 0 },
    { url: 'app.media.bg_05', count: 0 }
  ]
  @State maskOpacity: number = 0
  @State maskZIndex: number = -1
  @State maskImageX: number = 0
  @State maskImageY: number = 0

  // 奖励弹窗相关状态
  @State showReward: boolean = false
  @State rewardUrl: string = 'app.media.hw'

  // 检查是否集齐6张卡片
  private checkAllCollected(): boolean {
    return this.imageCount.every(item => item.count > 0)
  }

  // 随机选择奖励图片
  private chooseReward(): void {
    this.rewardUrl = Math.random() > 0.5 ? 'app.media.hw' : 'app.media.pg'
  }

  build() {
    Stack() {
      Column() {
        Grid() {
          ForEach(this.imageCount, (item: ImageCount, index: number) => {
            GridItem() {
              Badge({
                count: item.count,
                position: BadgePosition.RightTop,
                style: {
                  badgeSize: 16,
                  fontSize: 14
                }
              }) {
                Image($r(item.url))
                  .width(80)
              }
            }
          })
        }
        .columnsTemplate('1fr 1fr 1fr')
        .rowsTemplate('1fr 1fr')
        .width('100%')
        .height(300)
        .margin({ top: 100 })

        Button('立即抽卡')
          .width(200)
          .backgroundColor('#ed5b8c')
          .margin({ top: 50 })
          .onClick(() => {
            this.maskOpacity = 1
            this.maskZIndex = 99
            this.maskImageX = 1
            this.maskImageY = 1
            this.randomIndex = Math.floor(Math.random() * this.imageCount.length);
          })
      }
      .width('100%')
      .height('100%')

      Column({ space: 30 }) {
        Text('获得生肖卡')
          .fontColor('#f5ebcf')
          .fontSize(25)
          .fontWeight(FontWeight.Bold)
        Image($r(`app.media.img_0${this.randomIndex}`))
          .width(200)
          .scale({ x: this.maskImageX, y: this.maskImageY })
          .animation({ duration: 500 })
        Button('开心收下')
          .width(200)
          .height(50)
          .backgroundColor(Color.Transparent)
          .border({ width: 2, color: '#fff9e0' })
          .onClick(() => {
            this.maskOpacity = 0
            this.maskZIndex = -1
            this.maskImageX = 0
            this.maskImageY = 0

            this.imageCount[this.randomIndex] = {
              url: `app.media.img_0${this.randomIndex}`,
              count: this.imageCount[this.randomIndex].count + 1
            }

            if (this.checkAllCollected()) {
              this.chooseReward()
              this.showReward = true
            }
          })
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#cc000000')
      .justifyContent(FlexAlign.Center)
      .opacity(this.maskOpacity)
      .zIndex(this.maskZIndex)
      .animation({ duration: 1000 })

      // 奖励弹窗
      if (this.showReward) {
        Column({ space: 30 }) {
          Text('恭喜集齐所有生肖卡！')
            .fontColor('#ffffff')
            .fontSize(28)
            .fontWeight(FontWeight.Bold)
          Image($r(this.rewardUrl))
            .width(280)
            .height(280)
            .objectFit(ImageFit.Contain)
          Button('关闭奖励')
            .width(200)
            .backgroundColor('#ed5b8c')
            .onClick(() => {
              this.showReward = false
            })
        }
        .width('100%')
        .height('100%')
        .backgroundColor('#dd000000')
        .justifyContent(FlexAlign.Center)
        .zIndex(100)
        .animation({ duration: 500 })
      }
    }
  }
}