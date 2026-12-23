namespace Singularity.Apps.Music {

    [DBus (name = "dev.sinty.Collab.Music1")]
    public class MusicCollabBus : Object {
        private unowned MusicApp app;

        public MusicCollabBus (MusicApp app) {
            this.app = app;
        }

        public void receive (string title, string payload, string from) throws Error {
            string uri = payload.strip ();
            if (!Singularity.Collab.PlayTogether.is_remote_uri (uri)) throw new IOError.INVALID_DATA ("not a song address");
            app.ensure_window ().play_uris ({ uri });
        }

        public void join (string session, string title, string snapshot, string role, string from) throws Error {
            app.join_together (session, title, snapshot, role, from);
        }
    }
}
