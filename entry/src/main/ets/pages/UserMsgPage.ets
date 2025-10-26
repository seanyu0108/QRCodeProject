import { router } from '@kit.ArkUI'

//用户信息
class UserInfoData {
  name: string = ''
  value: string = ''
  textColor: ResourceColor = ''
}

@Entry
@Component
struct UserMsgPage {
  private userInfoList: Array<UserInfoData> = [
    {
      name: '电话',
      value: '17630136737',
      textColor: '#ff2253e3'
    },
    {
      name: '家庭地址',
      value: '广东省深圳市龙岗区',
      textColor: '#ff666363'
    },
    {
      name: '电子邮箱',
      value: 'yutianhao@example.com',
      textColor: '#ff2253e3'
    },
    {
      name: '组织',
      value: '华为技术有限公司',
      textColor: '#ff666363'
    },
    {
      name: '备注',
      value: '微信号：yutianhao',
      textColor: '#ff666363'
    }
  ]

  build() {
    Column({ space: 20 }) {
      Row() {
        Image($r('app.media.ic_back'))
          .width(25)
          .height(25)
          .objectFit(ImageFit.Contain)
          .onClick(() => {
            router.back()
          })
      }
      .justifyContent(FlexAlign.Start)
      .width('95%')
      .margin({ top: 10 })

      Row({ space: 10 }) {
        Image($r('app.media.profile03'))
          .width(60)
          .height(60)
          .objectFit(ImageFit.Contain)
        Text('于天豪')
          .fontSize(20)
          .fontWeight(600)
      }
      .width('90%')
      .alignItems(VerticalAlign.Top)

      List() {
        ForEach(this.userInfoList, (item: UserInfoData, index: number) => {
          if (index < 4) {
            ListItem() {
              UserListItem({ item: item })
            }
          } else if (index == 4) {
            ListItem() {
              UserListItem({ item: item })
            }
            .margin({ top: 30 })
          }
        })

      }
      .divider({
        strokeWidth: 1,
        color: '#ffc8c5c5'
      })

      Button() {
        Text('保存')
          .fontSize(20)
          .fontColor(Color.White)
      }
      .backgroundColor('#ff1bbe0f')
      .borderRadius(10)
      .width('95%')
      .margin({ top: 20 })
      .type(ButtonType.Normal)
      .padding(10)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#ffb0acac')
  }
}

@Component
struct UserListItem {
  private item: UserInfoData = new UserInfoData()

  build() {
    Row() {
      Text(this.item.name)
        .fontSize(18)
        .fontWeight(600)
        .width('30%')

      TextInput({ text: this.item.value })
        .borderWidth(0)
        .backgroundColor(Color.White)
        .width(210)
        .fontSize(18)
        .fontColor(this.item.textColor)
      Blank()
      Image($r('app.media.ic_arrow_right'))
        .width(20)
        .height(20)
        .objectFit(ImageFit.Contain)
    }
    .width('100%')
    .backgroundColor(Color.White)
    .padding({
      top: 15,
      bottom: 15,
      left: 10,
      right: 10
    })
  }
}