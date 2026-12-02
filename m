Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187567;
	b=thuVeh4mi3Rsi+zcPXTSosysYiLY/SIStuJrfIJ6G7hreyVSvBzu2QfhyZ+qgNC/4Ewc
	 x0r+P0sWeEtUQph0WNKPqEg7QL2pidpBuJKTwE6V6juPvwwf84GuaQnC48QFFFFbT51Oe
	 627v0Kp/MOrOlqqP/fTnB72txg/KZnzvJ2tY/o6TPdEXS/uydIoHrjRiH5EMkEoKwg/xd
	 0jgnIt7QJST/g4dMADHSVW/CWvuE4zPPK+V2cuaxVMGco6Y27zxp3XGYKVvwgICj2HxXQ
	 zhDXlrHo3HbHOnpodPQZmj6BxtulHzD1A8o/DWZ0bROODqa7OKCWi3IR1lTgZUXfPpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187567;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=UTtkxdnaFNxDX28PgCHwS6oF67POMqHljiccP6tEdoc=;
	b=gwfi8noKAJyrOgiHCLcNYX+iBEL60AcAf4JLfFJRkImv1aWmFg2kov5ZnTG5gO5RruQc
	 Me/kvZiAhLVHfCMed8z7cunz6GhMj/rfqyy6tx7l5S6goxUvN8O3cLB3hHrY3+XSP4WhY
	 6OToZ4e7fBmxWuY66KpJE/mTaJkaspiv54fOM0YLLuRyvFkqrfAYL3F3ZGOSHEAd351sR
	 K36vH3wu3vCPNqGkmhIwFKxfcw9YG7CYKCkAirldabd7gYN4J8am3bqiqQ3bkxmukTE7k
	 HLUDNWNuHry44j67ky64p62OvxHvbXWF/eF7A0weuFDRzy4VIrSi4b0A1OvWLYw42pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="L/sjPKxt";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 314B6606A31A
	for <dm-devel@lists.linux.dev>; Wed,  2 Dec 2026 04:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 314B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L/sjPKxt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796187567;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UTtkxdnaFNxDX28PgCHwS6oF67POMqHljiccP6tEdoc=;
	b=L/sjPKxts4KDrt7uMYppeY+NrAEH1Sk5x0CekDnCBFwfcKabGQYqhTtlIdHK1HPpOj2fpV
	f6YVri5bezB+DGizMFuNdV7hA9Mg3ZLyfL8fREHJhWRgCjtF5YZWDoSdQ0ePObHDlD6pJ7
	qtaTi9CQ/iAsNAyzWtjs4RZzRhzYSig=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-43-LGL6FEm5Nf25l9HVEDySiA-1; Wed,
 2 Dec 2026 04:59:23 +0000
X-MC-Unique: LGL6FEm5Nf25l9HVEDySiA-1
X-Mimecast-MFC-AGG-ID: LGL6FEm5Nf25l9HVEDySiA_1796187563
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id F18A11933B60;
	Wed,  2 Dec 2026 04:59:22 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A25411944B32;
	Wed,  2 Dec 2026 04:59:22 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6B24xLj3224422
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 1 Dec 2026 23:59:21 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6B24xL6Z224421;
	Tue, 1 Dec 2026 23:59:21 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>
Cc: device-mapper development <dm-devel@lists.linux.dev>,
        Martin Wilck <Martin.Wilck@suse.com>
Subject: [PATCH v2 1/4] multipathd: make the wakeup and drain idle_fd code generic
Date: Tue,  1 Dec 2026 23:59:15 -0500
Message-ID: <20261202045918.224384-2-bmarzins@redhat.com>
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
X-Mimecast-MFC-PROC-ID: Rpu6PstYOQJOroJtrlbuA5unXpsE8AqsaBSmmpxg7hg_1796187563
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

A future patch will add a new eventfd. Make the code to wake up
and drain an eventfd generic, so it can be reused.

Signed-off-by: Benjamin Marzinski <bmarzins@redhat.com>
---
 multipathd/uxlsnr.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/multipathd/uxlsnr.c b/multipathd/uxlsnr.c
index b8207306..e92784e5 100644
--- a/multipathd/uxlsnr.c
+++ b/multipathd/uxlsnr.c
@@ -384,21 +384,25 @@ static int execute_handler(struct client *c, struct vectors *vecs)
 	return c->handler->fn(c->cmdvec, &c->reply, vecs);
 }
 
-static void wakeup_listener(void)
+static void wakeup_listener(int event_fd)
 {
 	uint64_t one = 1;
 
-	if (idle_fd != -1 &&
-	    write(idle_fd, &one, sizeof(one)) != sizeof(one))
+	if (event_fd != -1 && write(event_fd, &one, sizeof(one)) != sizeof(one))
 		condlog(1, "%s: failed", __func__);
 }
 
-static void drain_idle_fd(int fd)
+static void wakeup_idle_listener(void)
+{
+	wakeup_listener(idle_fd);
+}
+
+static void drain_event_fd(int event_fd)
 {
 	uint64_t val;
 	int rc;
 
-	rc = read(fd, &val, sizeof(val));
+	rc = read(event_fd, &val, sizeof(val));
 	condlog(4, "%s: %d, %"PRIu64, __func__, rc, val);
 }
 
@@ -665,7 +669,7 @@ void *uxsock_listen(int n_socks, long *ux_sock_in, void *trigger_data)
 		condlog(1, "failed to create idle fd");
 		exit_daemon();
 	} else
-		set_wakeup_fn(&vecs->lock, wakeup_listener);
+		set_wakeup_fn(&vecs->lock, wakeup_idle_listener);
 
 	sigfillset(&mask);
 	sigdelset(&mask, SIGINT);
@@ -769,7 +773,7 @@ void *uxsock_listen(int n_socks, long *ux_sock_in, void *trigger_data)
 
 		if (polls[POLLFD_IDLE].fd != -1 &&
 		    polls[POLLFD_IDLE].revents & POLLIN)
-			drain_idle_fd(idle_fd);
+			drain_event_fd(idle_fd);
 
 		/* see if a client needs handling */
 		list_for_each_entry_safe(c, tmp, &clients, node) {
-- 
2.56.0

