Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187571;
	b=iIiHPDAnvcmwEK4vtxfqh/wHh5M84wzPfvSYCyAbZlg48msRCYqI7eJjjZ8PAXzwZX3c
	 5jQdNCtowZI7sqcQ0lm2yJSHamwkHPQEgYBWBzhKumm8FtK6VlaVVS9IuBGikxdG3v54V
	 Au5vqreimycofEoOGOiUcfMCdzoxt755q31dDOvToq+Gn0AlEQee5P4PCXlKdBcXTGl1j
	 ZxfLd/1zbScqMeXI7d4ABVqa2NzOfxIOcU3xLIpmdq/GpnFWggYeJCmINI2tvSU/VhuBZ
	 sDniEeMCennS41zy1+6LXfpJU0bQmkZe0zrJSMGLLxFUN3Vrx0i+whWJgDBy3HJmbDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187571;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:MIME-Version:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=rvrzpfO1uabSOqP7NqZNj5+1NqCO4ZN+LSCr16PsEL0=;
	b=I3d8bdNnrO/3hnOQq/QmboM0ffonl0VcPmyyrkmhD0/wD/Q7F7GXew5wTueBV6j5VhFV
	 rUIVHaQmMIndoozI51QuKAxbEC07ykn3lyLvvNj8MuEyRCS8cSUJfUfeu72WUCXnAhMF+
	 N78mtU/6oEubhm137ojfUX1B/cjNJWLSnMPHWOhR+hxzZtL3RUfqj7G196qis2OJzDnQO
	 ZboSn9W6tUZ5d6NRxmEkrJNhn1uFPNEtOXpHAK0T2+xkYYHgLrNbbu858lxXh9Miqiw2f
	 z68jJ6MbY0uAQq1qd2p1pZU8bwjpfbpmm7jgDxQLB6we+6szIGgbzFBue4gHyhr0fCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WVi7E9Ik;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7BE8606A329
	for <dm-devel@lists.linux.dev>; Wed,  2 Dec 2026 04:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7BE8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WVi7E9Ik
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796187570;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=rvrzpfO1uabSOqP7NqZNj5+1NqCO4ZN+LSCr16PsEL0=;
	b=WVi7E9IkiRvw8zqd/qICVNVRWXwhdLXxLrwU9xyovdEjjbZe4NAMh6y9mJhEBR4zimkiK+
	zbV/8bLf1mu1zRThauPOA6XZF8RcoJgpXt14KqRjHNTev5oUvWikbgOwRIVq7pNpecM6zB
	xy5PSOzntECaeLacTGY7LAdrvSID7Ws=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-45-vQJopOZwPRC7hKD61RD_lQ-1; Wed,
 2 Dec 2026 04:59:24 +0000
X-MC-Unique: vQJopOZwPRC7hKD61RD_lQ-1
X-Mimecast-MFC-AGG-ID: vQJopOZwPRC7hKD61RD_lQ_1796187563
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E8694197905A;
	Wed,  2 Dec 2026 04:59:22 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 98ADF18088A5;
	Wed,  2 Dec 2026 04:59:22 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6B24xLNS224418
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 1 Dec 2026 23:59:21 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6B24xIJ1224403;
	Tue, 1 Dec 2026 23:59:18 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>
Cc: device-mapper development <dm-devel@lists.linux.dev>,
        Martin Wilck <Martin.Wilck@suse.com>
Subject: [PATCH v2 0/4] multipath: add the ability to wait on events
Date: Tue,  1 Dec 2026 23:59:14 -0500
Message-ID: <20261202045918.224384-1-bmarzins@redhat.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: K_0PDt467Fr2Ym8IFSmQnFxJN4Hk-e7bC6-CtmTfdzc_1796187563
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Multipathd doesn't react immediately to multiple things. Reconfiguration        
doesn't happen immediately. Devices can be added and removed from the
system, and multipathd doesn't react until it gets a uevent. Sometimes
users need to wait for multipathd to finish handling these events before        
doing further work. For instance a user script that reconfigures
multipath, and then verifies the new configuration can fail if the
reconfigure doesn't happen fast enough. User scripts might also need to         
wait till a device is completely removed from multipath handling before         
they can continue, or wait for a multipath device to be fully added
through udev, etc.

This patchset doesn't add all of these wait commands. It just adds the
architecture for doing them and adds the "reconfigure wait" and
"reconfigure all wait" commands, to schedule and then wait for a
reconfigure. Tracking uevent removes and additions (and first change
events for multipath devices) so these can be waited on is more
complicated and I haven't finished with them yet. But I wanted to make
sure that we agree on the overall waiting architecture.

Differences from v1 (based on discussions with Martin Wilck)
0002:
- set closed wait_fd to -1 in cleanup_wait_fd()
- add bool is_waiting to uxlsnr clients, which is set when a client is
  added to a list and cleared when the client is done waiting for the
  event. check this in the uxlsnr thread, instead of a lockless check of
  the wait_node, before grabbing the client_wait_lock and accessing the
  wait_node.

0004:
- Don't wait for a reconfigure if you didn't schedule one
- Fix typos in new man page entries
- Add splice_wait_list() and use it to only wait for the next
  reconfigure, instead of until there are no pending reconfigures.

Benjamin Marzinski (4):
  multipathd: make the wakeup and drain idle_fd code generic
  multipathd: add infrastructure for uxlsnr waiting on events
  multipathd: make cli_handlers take a wait_node
  multipathd: add commands to wait for reconfigures to complete

 multipathd/callbacks.c     |   3 +
 multipathd/cli.c           |   1 +
 multipathd/cli.h           |   7 +-
 multipathd/cli_handlers.c  | 246 ++++++++++++++++++++-----------------
 multipathd/main.c          |  21 +++-
 multipathd/main.h          |   3 +-
 multipathd/multipathd.8.in |  18 ++-
 multipathd/uxlsnr.c        | 146 +++++++++++++++++++---
 multipathd/uxlsnr.h        |   5 +
 9 files changed, 317 insertions(+), 133 deletions(-)

-- 
2.56.0

