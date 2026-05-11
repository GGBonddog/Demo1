@Entry
@Component
export struct Demo17 {
  nums: number[] = [11, 22, 33]
  singers: string[] = ['张三', '李四', '王五', '豆豆']
  songs: string[] = ['歌曲一', '歌曲二', '歌曲三', '歌曲四']

  build() {
    Column({ space: 10 }) {
      // 循环：ForEach(循环的对象,回调函数:依次取循环的对象中的每一值,生成UI)

      ForEach(this.nums, (item: number, index: number) => {
        Text(`下标为:${index},当前值:${item},id=a`).id('a')
        Text(`下标为:${index},当前值:${item},id=b`).id('b')
      })

      Divider().color(Color.Blue)

      // id重复：可能造成重复的id只显示一次
      ForEach(this.nums, (item: number, index: number) => {
        Text(`下标为:${index},当前值:${item},id=a`).id('a')
        Text(`下标为:${index},当前值:${item},id=b`).id('b')
      }, (item: number, index: number) => 'aa')

      // 循环：ForEach(循环的对象,回调函数:依次取循环的对象中的每一值,回调函数:返回字符串,做id)
      ForEach(this.songs, (item: string, index: number) => {
        Row({ space: 100 }) {
          Text(item)
          Text(this.singers[index])
          Text('×')
        }.border({ width: 1, color: Color.Red })
        .width('100%')
        .height(50)
      }, (item: string, index: number): string => item.toString())
    }
  }
}