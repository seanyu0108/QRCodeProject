import router from '@ohos.router';
import { ListData, listData } from '../mockData/data'

@Entry
@Component
export struct Index {
  private list: Array<ListData> = listData

  build() {
    Column({ space: 20 }) {

      // 用户信息
      Row({ space: 10 }) {
        Image($r('app.media.profile03'))
          .width(60)
          .height(60)
          .borderRadius(60)
        Text('个人情况')
          .fontWeight(FontWeight.Bold)
          .fontSize(18)
          .fontColor('#104593')
      }
      .width('100%')
      .padding(10)
      .justifyContent(FlexAlign.Start)
      .backgroundColor('#fff')
      .onClick(() => {
        router.pushUrl({
          url: 'pages/UserMsgPage'
        })
      })

      // 列表
      List({ space: 22 }) {
        ForEach(this.list, (item: ListData, index) => {
          ListItem() {
            this.listItemBox(item.icon, item.name)
          }
          .onClick(() => {
            index === 0 && router.pushUrl({
              url: 'pages/BusinessCardQRCode'
            })
          })
        })
      }
      .divider({
        strokeWidth: 8,
        color: '#eee'
      })
      .backgroundColor('#fff')

    }

    .height('100%')
    .width('100%')
    .backgroundColor('#eee')

  }

  /**
   * @param img  图片
   * @param title 标题
   */
  @Builder
  listItemBox(img: Resource | string, title: string) {
    Row() {
      Row({ space: 4 }) {
        // 图标
        Image(img).width(28)
        // 文字
        Text(title)
          .fontSize(18)
      }
      .layoutWeight(1)

      // 跳转图标
      Image($r('app.media.ic_arrow_right')).width(24)
    }
    .padding(10)
  }
}