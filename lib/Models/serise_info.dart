class SerisInfoModel {
  Info? info;

  SerisInfoModel({this.info});

  SerisInfoModel.fromJson(Map<String, dynamic> json) {
    info = json['info'] != null ? Info.fromJson(json['info']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (info != null) {
      data['info'] = info!.toJson();
    }
    return data;
  }
}

class Info {
  String? name;
  String? cover;
  String? plot;
  String? cast;
  String? director;
  String? genre;
  String? releaseDate;
  String? lastModified;
  String? rating;
  int? rating5based;
  List<String>? backdropPath;
  String? youtubeTrailer;
  String? episodeRunTime;
  String? categoryId;

  Info(
      {this.name,
      this.cover,
      this.plot,
      this.cast,
      this.director,
      this.genre,
      this.releaseDate,
      this.lastModified,
      this.rating,
      this.rating5based,
      this.backdropPath,
      this.youtubeTrailer,
      this.episodeRunTime,
      this.categoryId});

  Info.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    cover = json['cover'];
    plot = json['plot'];
    cast = json['cast'];
    director = json['director'];
    genre = json['genre'];
    releaseDate = json['releaseDate'];
    lastModified = json['last_modified'];
    rating = json['rating'];
    rating5based = json['rating_5based'];
    backdropPath = json['backdrop_path'].cast<String>();
    youtubeTrailer = json['youtube_trailer'];
    episodeRunTime = json['episode_run_time'];
    categoryId = json['category_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['cover'] = cover;
    data['plot'] = plot;
    data['cast'] = cast;
    data['director'] = director;
    data['genre'] = genre;
    data['releaseDate'] = releaseDate;
    data['last_modified'] = lastModified;
    data['rating'] = rating;
    data['rating_5based'] = rating5based;
    data['backdrop_path'] = backdropPath;
    data['youtube_trailer'] = youtubeTrailer;
    data['episode_run_time'] = episodeRunTime;
    data['category_id'] = categoryId;
    return data;
  }
}
