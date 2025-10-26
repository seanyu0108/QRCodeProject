import { router } from '@kit.ArkUI'

@Entry
@Component
struct BusinessCardQRCode {
  private qrName: string = 'WeiXinName： yutianhao'

  build() {
    Column({ space: 20 }) {
      Row() {
        Image($r('app.media.ic_back'))
          .width(30)
          .height(30)
          .objectFit(ImageFit.Contain)
          .onClick(() => {
            router.back()
          })
      }
      .justifyContent(FlexAlign.Start)
      .width('90%')
      .margin({ top: 20 })

      Text('我的名片')
        .fontSize(30)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 100 })
      QRCode(this.qrName)
        .width(300)
        .height(300)

      Text('扫描二维码获取我的联系信息')
        .fontSize(25)
        .fontColor(Color.Gray)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#f5f5f5')
  }
}
