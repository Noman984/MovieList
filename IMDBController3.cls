public with sharing class IMDBController3 {

    // Wrapper class — used for safe JSON serialization of error responses
    public class MovieResult {
        public Boolean success;
        public String error;
        public String detail;
        public List<Object> result;

        public MovieResult(Boolean success, String error, String detail) {
            this.success = success;
            this.error   = error;
            this.detail  = detail;
            this.result  = new List<Object>();
        }
    }

    // ─── Initial search ────────────────────────────────────────────────────────
    @AuraEnabled(cacheable=true)
    public static String getMovies(String searchText) {
        try {
            HttpRequest req = new HttpRequest();
            req.setEndpoint(
                'callout:Apicollection/api/imdb/search?query=' +
                EncodingUtil.urlEncode(searchText, 'UTF-8')
            );
            req.setMethod('GET');
            req.setHeader('x-rapidapi-key',  'a88ca0396emsha7ab0e42528c42bp16a35djsn638e01a6eed6');
            req.setHeader('x-rapidapi-host', 'imdb236.p.rapidapi.com');

            Http http = new Http();
            HttpResponse res = http.send(req);

            if (res.getStatusCode() == 200) {
                return res.getBody();
            } else {
                MovieResult err = new MovieResult(
                    false,
                    'HTTP ' + res.getStatusCode() + ' - ' + res.getStatus(),
                    res.getBody()
                );
                return JSON.serialize(err);
            }
        } catch (Exception e) {
            MovieResult err = new MovieResult(false, e.getMessage(), null);
            return JSON.serialize(err);
        }
    }

    // ─── Load more (pagination via nextCursorMark) ─────────────────────────────
    @AuraEnabled
    public static String getMoreMovies(String searchText, String cursorMark) {
        try {
            HttpRequest req = new HttpRequest();
            req.setEndpoint(
                'callout:Apicollection/api/imdb/search?query=' +
                EncodingUtil.urlEncode(searchText, 'UTF-8') +
                '&cursorMark=' +
                EncodingUtil.urlEncode(cursorMark, 'UTF-8')
            );
            req.setMethod('GET');
            req.setHeader('x-rapidapi-key',  'a88ca0396emsha7ab0e42528c42bp16a35djsn638e01a6eed6');
            req.setHeader('x-rapidapi-host', 'imdb236.p.rapidapi.com');

            Http http = new Http();
            HttpResponse res = http.send(req);

            if (res.getStatusCode() == 200) {
                return res.getBody();
            } else {
                MovieResult err = new MovieResult(
                    false,
                    'HTTP ' + res.getStatusCode() + ' - ' + res.getStatus(),
                    res.getBody()
                );
                return JSON.serialize(err);
            }
        } catch (Exception e) {
            MovieResult err = new MovieResult(false, e.getMessage(), null);
            return JSON.serialize(err);
        }
    }
}