Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187568;
	b=fNqGgRlbuZOJ03dPCMRfWoLZaSdjDA75ur/trLmaHycY+8WYXwrp9wvdzehIJMyrYJUk
	 cm/bqvfvF+vFaIZulWdbiC5aFNzn3nbJo5cFZz0oyi6UDPWoS0cJW/YqPh0sggApZ2cyL
	 weIrPK98izraIDDjSNxIAQeWHcMd1lZS/26R8NfXAtqQMu9UXbB4FRThhpV7pJy7ro1Hd
	 r2UdJBC9a6tw2lrVr5L3qaiHPtNqPr/VOENZ0nVm+8hVgxH3NR71RtfW1RG+hDYL7nAx0
	 U7xxxRnxyUqOy8D5K9v0iE9zQNXKmSrOEmbdmSoWAuhxm/zokrE6BVN4N9kNJQe0EAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187568;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=JW2744l1D3yUR7BbZacmaNptvJZ9zPKS28XrIF0Symw=;
	b=I2OvkpEiFsJf61hZFnmN8wLga/M9UBzO/4puTGvLR5NkewH52+okSlTv9WXRPLFKh1hu
	 ZcyTBXhl6AYTEXjkKfLikVVeud6KV+eg1bvQz4/hNOxSNkTol7UWfEcdLFBSz6FXePiT1
	 VMHcFnxJY6+SGFVsil6Z+hGKZGWBnOTMHy+vPC9Y/4ZFvIGgGA4jv88oZWUEZtaYFz0Uf
	 MHHnfGTCjNByK45rcGea/j36Xdk5CSZDddHglXdw4fe29SQ9HkyLLsqOF891nRq6pi776
	 OyLVdzydj2qrM4mHSIQxkabNx7mMSaly5pfDhSNux1ebrk4Nia5d30n70d/Rede4G3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YCl3cWGR;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A390606A322
	for <dm-devel@lists.linux.dev>; Wed,  2 Dec 2026 04:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A390606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YCl3cWGR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796187567;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JW2744l1D3yUR7BbZacmaNptvJZ9zPKS28XrIF0Symw=;
	b=YCl3cWGRJpOmmlF7EiFxhG+jaLnhwWGY2Jx3s8UrRFKO1BUoWfgF+/8MvSAoE4XX/LNCyh
	dKqmtdVxlcJoipOx9ZN0bb98iTTDpNy24Vars6qUAlRLyOFWYAE4vDRh5Kf45iOfxQzvv1
	U+pvnzmoNoFm4CzoD+vkTjd1VvdDBZw=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-256-P3DBmZxoOt6NsXXX_UArtg-1; Wed,
 2 Dec 2026 04:59:24 +0000
X-MC-Unique: P3DBmZxoOt6NsXXX_UArtg-1
X-Mimecast-MFC-AGG-ID: P3DBmZxoOt6NsXXX_UArtg_1796187563
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4C83F180B5D6;
	Wed,  2 Dec 2026 04:59:23 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id F0D7519373D8;
	Wed,  2 Dec 2026 04:59:22 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6B24xL1H224433
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 1 Dec 2026 23:59:21 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6B24xLQc224432;
	Tue, 1 Dec 2026 23:59:21 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>
Cc: device-mapper development <dm-devel@lists.linux.dev>,
        Martin Wilck <Martin.Wilck@suse.com>
Subject: [PATCH v2 2/4] multipathd: add infrastructure for uxlsnr waiting on events
Date: Tue,  1 Dec 2026 23:59:16 -0500
Message-ID: <20261202045918.224384-3-bmarzins@redhat.com>
In-Reply-To: <20261202045918.224384-1-bmarzins@redhat.com>
References: <20261202045918.224384-1-bmarzins@redhat.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: AjXkNROrdFXfuKFCfY7XYbaprzMx-nQoXdnmFNB_X94_1796187563
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

There are multiple things that can happen to multipathd and the
devices it tracks, that multipathd only finishes handling later. User
programs may need to wait for these changes to complete before
continuing.

This commit add the architecture for waiting for events to occur. A
future patch will add the ability to actually register these wait
events. uxlnsr clients waiting for events will put themselves on the
wait list for the specific event they are waiting for with
wait_for_event(). If they exit early, they will take themselves off
with stop_waiting_for_event(). When the event occurs, the thread
processing the event will call wakeup_event_waiter() to remove all
clients from that wait list, and send a wakeup to the uslsnr thread
telling it to check the event waiters. This works via an eventfd, using
the same code as idle_fd currently does. Waiting clients check if their
event has occured by checking if they are still on a wait list, via
finished_waiting().

Signed-off-by: Benjamin Marzinski <bmarzins@redhat.com>
---
 multipathd/main.c   |   7 +++
 multipathd/uxlsnr.c | 118 ++++++++++++++++++++++++++++++++++++++++----
 multipathd/uxlsnr.h |   4 ++
 3 files changed, 120 insertions(+), 9 deletions(-)

diff --git a/multipathd/main.c b/multipathd/main.c
index 9bce4d6b..1bb8eac8 100644
--- a/multipathd/main.c
+++ b/multipathd/main.c
@@ -2009,6 +2009,12 @@ uxlsnrloop (void * ap)
 		goto out_sock;
 	}
 
+	if (init_wait_fd() < 0) {
+		condlog(1, "Failed to open wait_fd: %m");
+		exit_daemon();
+		goto out_sock;
+	}
+
 	/* Tell main thread that thread has started */
 	post_config_state(DAEMON_CONFIGURE);
 
@@ -3917,6 +3923,7 @@ static void cleanup_child(void)
 	cleanup_threads();
 	cleanup_vecs();
 	cleanup_bindings();
+	cleanup_wait_fd();
 	if (poll_dmevents)
 		cleanup_dmevent_waiter();
 
diff --git a/multipathd/uxlsnr.c b/multipathd/uxlsnr.c
index e92784e5..1161c924 100644
--- a/multipathd/uxlsnr.c
+++ b/multipathd/uxlsnr.c
@@ -49,11 +49,13 @@ enum {
 	CLT_PARSE,
 	CLT_LOCKED_WORK,
 	CLT_WORK,
+	CLT_WAIT,
 	CLT_SEND,
 };
 
 struct client {
 	struct list_head node;
+	struct list_head wait_node; /* for clients waiting on an event */
 	struct timespec expires;
 	int state;
 	int fd;
@@ -65,6 +67,7 @@ struct client {
 	size_t cmd_len, len;
 	int error;
 	bool is_root;
+	bool is_waiting;
 };
 
 /* Indices for array of poll fds */
@@ -73,9 +76,13 @@ enum {
 	POLLFD_UX2,
 	POLLFD_NOTIFY,
 	POLLFD_IDLE,
+	POLLFD_WAIT,
 	POLLFDS_BASE,
 };
 
+/* Add a new revents value to signal that a waiter wakeup event occurred */
+#define POLLWAIT 0x10000
+
 #define POLLFD_CHUNK (4096 / sizeof(struct pollfd))
 /* Minimum number of pollfds to reserve for clients */
 #define MIN_POLLS (POLLFD_CHUNK - POLLFDS_BASE)
@@ -99,6 +106,8 @@ static LIST_HEAD(clients);
 static struct pollfd *polls;
 static int notify_fd = -1;
 static int idle_fd = -1;
+static int wait_fd = -1;
+static pthread_mutex_t client_wait_lock = PTHREAD_MUTEX_INITIALIZER;
 static bool clients_need_lock = false;
 
 static bool _socket_client_is_root(int fd)
@@ -116,6 +125,8 @@ static bool _socket_client_is_root(int fd)
 	return false;
 }
 
+static void stop_waiting_for_event(struct client *c);
+
 /*
  * kill off a dead client
  */
@@ -123,6 +134,7 @@ static void dead_client(struct client *c)
 {
 	int fd = c->fd;
 	list_del_init(&c->node);
+	stop_waiting_for_event(c);
 	c->fd = -1;
 	reset_strbuf(&c->reply);
 	if (c->cmdvec)
@@ -152,6 +164,7 @@ static void new_client(int ux_sock, int non_root_clients)
 		return;
 	}
 	INIT_LIST_HEAD(&c->node);
+	INIT_LIST_HEAD(&c->wait_node);
 	c->fd = fd;
 	c->state = CLT_RECV;
 	c->is_root = _socket_client_is_root(c->fd);
@@ -384,6 +397,23 @@ static int execute_handler(struct client *c, struct vectors *vecs)
 	return c->handler->fn(c->cmdvec, &c->reply, vecs);
 }
 
+int init_wait_fd(void)
+{
+	wait_fd = eventfd(0, EFD_NONBLOCK | EFD_CLOEXEC);
+
+	if (wait_fd < 0)
+		return -1;
+	return 0;
+}
+
+void cleanup_wait_fd(void)
+{
+	if (wait_fd >= 0) {
+		close(wait_fd);
+		wait_fd = -1;
+	}
+}
+
 static void wakeup_listener(int event_fd)
 {
 	uint64_t one = 1;
@@ -397,6 +427,54 @@ static void wakeup_idle_listener(void)
 	wakeup_listener(idle_fd);
 }
 
+/*
+ * This function must only be called by the uxlsnr thread (usually by a
+ * cli_hander) since c->is_waiting can only be accessed by the uxlsnr thread
+ */
+void wait_for_event(struct list_head *wait_node, struct list_head *wait_list)
+{
+	struct client *c = list_entry(wait_node, struct client, wait_node);
+
+	pthread_mutex_lock(&client_wait_lock);
+	list_add(wait_node, wait_list);
+	pthread_mutex_unlock(&client_wait_lock);
+	c->is_waiting = true;
+}
+
+void wakeup_event_waiter(struct list_head *wait_list)
+{
+	bool have_waiter = false;
+
+	pthread_mutex_lock(&client_wait_lock);
+	while (list_pop(wait_list))
+		have_waiter = true;
+	pthread_mutex_unlock(&client_wait_lock);
+	if (have_waiter)
+		wakeup_listener(wait_fd);
+}
+
+static void stop_waiting_for_event(struct client *c)
+{
+	if (c->is_waiting) {
+		pthread_mutex_lock(&client_wait_lock);
+		list_del_init(&c->wait_node);
+		pthread_mutex_unlock(&client_wait_lock);
+		c->is_waiting = false;
+	}
+}
+
+static bool finished_waiting(struct client *c)
+{
+	bool ret;
+
+	pthread_mutex_lock(&client_wait_lock);
+	ret = list_empty(&c->wait_node);
+	pthread_mutex_unlock(&client_wait_lock);
+	if (ret)
+		c->is_waiting = false;
+	return ret;
+}
+
 static void drain_event_fd(int event_fd)
 {
 	uint64_t val;
@@ -466,8 +544,7 @@ enum {
 	STM_BREAK,
 };
 
-static int client_state_machine(struct client *c, struct vectors *vecs,
-				short revents)
+static int client_state_machine(struct client *c, struct vectors *vecs, int revents)
 {
 	ssize_t n;
 
@@ -549,8 +626,11 @@ static int client_state_machine(struct client *c, struct vectors *vecs,
 			check_for_locked_work(c);
 			pthread_cleanup_pop(1);
 			condlog(4, "%s: cli[%d] grabbed lock", __func__, c->fd);
-			set_client_state(c, CLT_SEND);
-			/* Wait for POLLOUT */
+			if (!c->error && c->is_waiting)
+				set_client_state(c, CLT_WAIT);
+			else
+				set_client_state(c, CLT_SEND);
+			/* Wait for POLLOUT or POLLWAIT */
 			return STM_BREAK;
 		} else {
 			condlog(4, "%s: cli[%d] waiting for lock", __func__, c->fd);
@@ -559,8 +639,18 @@ static int client_state_machine(struct client *c, struct vectors *vecs,
 
 	case CLT_WORK:
 		c->error = execute_handler(c, vecs);
-		set_client_state(c, CLT_SEND);
-		/* Wait for POLLOUT */
+		if (!c->error && c->is_waiting)
+			set_client_state(c, CLT_WAIT);
+		else
+			set_client_state(c, CLT_SEND);
+		/* Wait for POLLOUT or POLLWAIT */
+		return STM_BREAK;
+
+	case CLT_WAIT:
+		if (!(revents & POLLWAIT))
+			return STM_BREAK;
+		if (finished_waiting(c))
+			set_client_state(c, CLT_SEND);
 		return STM_BREAK;
 
 	case CLT_SEND:
@@ -617,10 +707,11 @@ static void check_timeout(struct client *c)
 		c->fd, (long)c->expires.tv_sec, c->expires.tv_nsec / 1000000);
 
 	c->error = -ETIMEDOUT;
+	stop_waiting_for_event(c);
 	set_client_state(c, CLT_SEND);
 }
 
-static void handle_client(struct client *c, struct vectors *vecs, short revents)
+static void handle_client(struct client *c, struct vectors *vecs, int revents)
 {
 	if (revents & (POLLHUP|POLLERR)) {
 		c->error = -ECONNRESET;
@@ -677,6 +768,7 @@ void *uxsock_listen(int n_socks, long *ux_sock_in, void *trigger_data)
 	sigdelset(&mask, SIGHUP);
 	sigdelset(&mask, SIGUSR1);
 	while (1) {
+		int wait_event = 0;
 		struct client *c, *tmp;
 		int i, n_pfds, poll_count, num_clients, non_root_clients;
 		struct timespec __timeout, *timeout;
@@ -733,6 +825,9 @@ void *uxsock_listen(int n_socks, long *ux_sock_in, void *trigger_data)
 		else
 			polls[POLLFD_IDLE].events = 0;
 
+		polls[POLLFD_WAIT].fd = wait_fd;
+		polls[POLLFD_WAIT].events = POLLIN;
+
 		/* setup the clients */
 		i = POLLFDS_BASE;
 		list_for_each_entry(c, &clients, node) {
@@ -775,13 +870,18 @@ void *uxsock_listen(int n_socks, long *ux_sock_in, void *trigger_data)
 		    polls[POLLFD_IDLE].revents & POLLIN)
 			drain_event_fd(idle_fd);
 
+		if (polls[POLLFD_WAIT].revents & POLLIN) {
+			drain_event_fd(wait_fd);
+			wait_event = POLLWAIT;
+		}
+
 		/* see if a client needs handling */
 		list_for_each_entry_safe(c, tmp, &clients, node) {
-			short revents = 0;
+			int revents = wait_event;
 
 			for (i = POLLFDS_BASE; i < n_pfds; i++) {
 				if (polls[i].fd == c->fd) {
-					revents = polls[i].revents;
+					revents |= polls[i].revents;
 					break;
 				}
 			}
diff --git a/multipathd/uxlsnr.h b/multipathd/uxlsnr.h
index a331e23b..d33920ea 100644
--- a/multipathd/uxlsnr.h
+++ b/multipathd/uxlsnr.h
@@ -6,5 +6,9 @@
 bool waiting_clients(void);
 void uxsock_cleanup(void *arg);
 void *uxsock_listen(int n_socks, long *ux_sock, void *trigger_data);
+int init_wait_fd(void);
+void cleanup_wait_fd(void);
+void wait_for_event(struct list_head *wait_node, struct list_head *wait_list);
+void wakeup_event_waiter(struct list_head *wait_list);
 
 #endif
-- 
2.56.0

