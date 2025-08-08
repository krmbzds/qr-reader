# QR Reader 🔳

A minimal Sinatra-based service to scan QR codes from images or PDFs.

## 🚀 Features

- Accepts **image** or **PDF** uploads via `/scan`
- Extracts **QR code** data using `zbarimg`
- Converts **PDFs to images** via `MiniMagick`
- **Token-based authentication** using a Bearer token

## 🔧 Requirements

- Ruby 3.x
- Docker (optional)

## 🐳  Run with Docker

If you prefer to use Docker, follow these steps.

### Create `.env` file

Define your **`AUTH_TOKEN`** in a `.env` file:

```bash
AUTH_TOKEN=super-secret-token
````

### Build and Run the Service

Run the following command to build and start the service using Docker Compose:

```bash
docker-compose up --build
```

This will build the Docker image, set up the environment, and expose the app on [http://localhost:9292](http://localhost:9292).

## 💻  Run Locally

If you don’t want to use Docker, follow these steps to run the service locally.

### Set Up Environment Variables

Create a `.env` file in the root of your project or export the **`AUTH_TOKEN`** directly in the terminal.

#### Using `.env` file

```bash
AUTH_TOKEN=super-secret-token
```

#### Export in terminal

```bash
export AUTH_TOKEN=super-secret-token
```

### Install Dependencies

#### System Dependencies

##### Debian-based Linux Distro via APT

```bash
apt install zbar-tools poppler-utils
```

##### macOS via Homebrew

```bash
brew install zbar poppler
```

Run `bundle install` to install required dependencies.

```bash
bundle install
```

### Run the Sinatra App

Start the Sinatra app by running:

```bash
ruby app.rb
```

The app will be available at [http://localhost:9292](http://localhost:9292).

## 📡 API Endpoints

### `POST /scan`

Upload an image or PDF to extract QR code data.

#### Request

```bash
curl -X POST http://localhost:9292/scan \
  -H "Authorization: Bearer <your-token>" \
  -F "file=@path/to/file.png"
```

#### Response

```json
{
  "qr_code": "https://example.com"
}
```

### `GET /health`

Simple health check.

#### Request

```bash
curl http://localhost:9292/health
```

#### Response

```json
{
  "status": "ok"
}
```

## 🔐 Auth

All requests to `/scan` require a Bearer token for authentication. Set your **`AUTH_TOKEN`** in the `.env` file or export it in the terminal:

```bash
export AUTH_TOKEN=super-secret-token
```

## Is it any good?

Yes.

## Contributing

1. [Fork the repository][Fork]
2. Create your feature branch (`git checkout -b add-irish-support`)
3. Commit your changes (`git commit -am 'Add Irish language support'`)
4. Push to the branch (`git push origin add-irish-support`)
5. Create a new Pull Request


### Donations ❤️

You can donate me at [Liberapay][Donation]. Thanks! ☕️

## License

Copyright © 2025 [Kerem Bozdas][Personal Webpage]

This project is available under the terms of the [MIT License][License].

[Donation]: https://liberapay.com/krmbzds/donate
[Fork]: https://github.com/krmbzds/qr-reader/fork
[License]: http://kerem.mit-license.org
[Personal Webpage]: http://kerembozdas.com
