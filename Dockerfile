# 1. OSの土台となるRubyのバージョンを指定
FROM ruby:3.0.6

# 2. Railsの動作に必要なライブラリをインストール（MySQL接続用など）
# apt-get update: パッケージリストを最新にする
# build-essential: コンパイルに必要なツールセット
# default-mysql-client: MySQLと通信するためのツール
RUN apt-get update -qq && apt-get install -y build-essential libpq-dev nodejs default-mysql-client

# 3. コンテナ（仮想の箱）の中での作業用フォルダを作成・移動
WORKDIR /myapp

# 4. パソコン側にあるライブラリ一覧（Gemfile）をコンテナの中にコピー
COPY Gemfile /myapp/Gemfile
COPY Gemfile.lock /myapp/Gemfile.lock

# 5. ライブラリをインストール（コンテナの中にRails環境を構築）
RUN bundle install

# 6. パソコン側のプログラム全ファイルをコンテナの中にコピー
COPY . /myapp

# 7. Railsサーバーを起動するコマンド
# -b 0.0.0.0: どこからでもアクセスできるように設定
CMD ["rails", "server", "-b", "0.0.0.0"]