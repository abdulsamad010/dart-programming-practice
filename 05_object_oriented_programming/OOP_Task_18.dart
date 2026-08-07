void main() {
  Song s = Song();
  Video v = Video();
  Podcast p = Podcast();

  MediaPlayer mp = MediaPlayer();
  mp.addMedia(s);
  mp.addMedia(v);
  mp.addMedia(p);
  mp.playAll();

  DownloadManager dm = DownloadManager();
  dm.addDownload(s);
  dm.addDownload(v);
  dm.downloadAll();
}

abstract class Playable {
  void play();
  void pause();
}

abstract class Downloadable {
  void download();
}

class Song implements Playable, Downloadable {
  @override
  void play() {
    print("Song Play");
  }

  @override
  void pause() {
    print("Song paused");
  }

  @override
  void download() {
    print("Song downloading");
  }
}

class Video implements Playable, Downloadable {
  @override
  void play() {
    print("Video Play");
  }

  @override
  void pause() {
    print("Video paused");
  }

  @override
  void download() {
    print("Video downloading");
  }
}

class Podcast implements Playable {
  @override
  void play() {
    print("Podcast Play");
  }

  @override
  void pause() {
    print("Podcast paused");
  }
}

class MediaPlayer {
  List<Playable> media = [];

  void addMedia(Playable p) {
    media.add(p);
  }

  void playAll() {
    for (int i = 0; i < media.length; i++) {
      media[i].play();
    }
  }
}

class DownloadManager {
  List<Downloadable> downloads = [];

  void addDownload(Downloadable d) {
    downloads.add(d);
  }

  void downloadAll() {
    for (int i = 0; i < downloads.length; i++) {
      downloads[i].download();
    }
  }
}
