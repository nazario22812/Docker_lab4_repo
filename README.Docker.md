### Building and running your application

When you're ready, start your application by running:
`docker compose up --build`.

### Deploying your application to the cloud

First, build your image, e.g.: `docker build -t myapp .`.
If your cloud uses a different CPU architecture than your development
machine (e.g., you are on a Mac M1 and your cloud provider is amd64),
you'll want to build the image for that platform, e.g.:
`docker build --platform=linux/amd64 -t myapp .`.

Then, push it to your registry, e.g. `docker push myregistry.com/myapp`.

Consult Docker's [getting started](https://docs.docker.com/go/get-started-sharing/)
docs for more detail on building and pushing.


Wprowadzone modyfikacje: Połączono polecenia apt-get update, apt-get install, apt-get clean oraz rm -rf /var/lib/apt/lists/* w jedną wspólną instrukcję RUN za pomocą operatora && \.

Krótkie uzasadnienie: Każda instrukcja RUN w pliku Dockerfile tworzy w systemie nową warstwę (layer), co zwiększa rozmiar obrazu. Połączenie ich w jedną instrukcję zmniejsza liczbę warstw. Dodatkowo, usunięcie pamięci podręcznej menedżera pakietów (listy apt) od razu w tej samej warstwie, w której instalowano serwer Apache, znacząco redukuje ostateczną wagę (rozmiar) obrazu, co jest jedną z najważniejszych dobrych praktyk przy pisaniu zoptymalizowanych plików Dockerfile.


Na podstawie polecenia docker history web100 widać, że nasz zoptymalizowany plik Dockerfile dodał 5 nowych warstw na szczycie obrazu bazowego ubuntu, jednak tylko 2 z nich fizycznie zwiększają rozmiar obrazu na dysku
