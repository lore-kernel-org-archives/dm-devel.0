Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324178;
	b=K9pKE2HjM34Nw2IMbO2h9Z7CZS4vbdHBhfBrWPIa9SjMSgH6i1QJ1W69AzhWx9Jyok6V
	 v0DKFiZ7ezuaP6ZuxD1wesLm+3QJWsVXrwBzsr1z5d5v2d2AGtpl3xsEf18BkuMK9iKtd
	 Baxdme1gQUPSGBdFcGWWCHKt53+OxthuruC5ML+sqlLg3gt5oC5IeOX9dZiGEhWCcEBT/
	 2+ovGbfHyvfIUVA5q2IFpV6DY/tmJkF3q+ysrulbDqJlRrODo1z72zaxgkuax7frEJKwe
	 QuyuIBX6UAToPkCf/mOGxyU3TwfqLGPPFNWyuUkhyE/UM7vqn9WDuLj3cD6xeEurPdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324178;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=UjJQ7TQxdmnWPBxqiz8r9+mFqvKnJ3Z4d1bRb/Gr+WE=;
	b=QGxGUUAKFQ5sTO6ChntupFdfs84eZgpEdOFHf7pEabYqoOADm0TvaczMMeB+88h/A6oI
	 nFFJ/ezdYjJSChfJbdDOSPXTQczEgf1AJ2R2Vyxc9RJ8lJtBaMcZaDXOKSkYJUck86ddv
	 ZJUaT+pMvYx7K54OwJAQQKHktNNQiMjzyK38E/vxEa7021GF3M+M95eyu1Wk1ec+1ZXqP
	 wcEfUtrSW87ltzqtK3Qbx0AM/W/qlUM6r/GMC/UjOWnJCCiPguEcGH200b7wjSl21cfE2
	 bQNu/PEJ7w22YjWzmzrBgw0JKh1N1gjPE8nv6swHX3VPe+KYayRe83N7/lT37g3b/Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ChfBB0C7;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56983606A322
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 08:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56983606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ChfBB0C7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797324176;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=UjJQ7TQxdmnWPBxqiz8r9+mFqvKnJ3Z4d1bRb/Gr+WE=;
	b=ChfBB0C7QM3bSvGVRfEtjwqJKOfLAqFTRJEp03pkTjWZhS39iE2YqbdAOaGbHd3U/Y3ND1
	9q71C61CoTTqs3ExuOtj0A+aTcEww2gFAkCzXF6mTlHmOo9F3180PaekJPu0IALyUoGEbk
	e3HQNWl603sqXqf2x2Ta/3MSd5UdAhQ=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-594-NHaFyGdNMUiHNhe3N05Y_Q-1; Tue,
 15 Dec 2026 08:42:52 +0000
X-MC-Unique: NHaFyGdNMUiHNhe3N05Y_Q-1
X-Mimecast-MFC-AGG-ID: NHaFyGdNMUiHNhe3N05Y_Q_1797324171
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id BA8DB19560A6;
	Tue, 15 Dec 2026 08:42:51 +0000 (UTC)
Received: from gandhale-mac.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id F28183001446;
	Tue, 15 Dec 2026 08:42:49 +0000 (UTC)
From: Ganesh Andhale <gandhale@redhat.com>
To: dm-devel@lists.linux.dev
Cc: bmarzins@redhat.com,
	mwilck@suse.com
Subject: [PATCH v2 0/1] multipathd: support flushing reloads for queue limit changes
Date: Tue, 15 Dec 2026 14:12:46 +0530
Message-ID: <20261215084247.85990-1-gandhale@redhat.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5ipHsXrLmWzsV3at50BrFvvjFMliOcvdGGwFF2CAEpU_1797324171
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

This patch adds "reload map <map> flushio" so users can refresh queue
limits after changing an underlying path without resizing or recreating
the map. A flushing reload can fail queued I/O, so plain reload retains
its existing behavior.

Changes since v1:
- Rebased onto the openSUSE queue branch at 7eed0b53.
- Preserved the write-protect handling introduced by eca7dde1 in
  uev_update_path(). The reload there passes false, as do the other
  ordinary reload paths. Only the flushio command requests a flush.

Ganesh Andhale (1):
  multipathd: add a flushing reload command

 libmultipath/configure.c   |  1 +
 libmultipath/configure.h   |  2 ++
 libmultipath/print.c       |  2 ++
 multipathd/callbacks.c     |  2 ++
 multipathd/cli.c           |  1 +
 multipathd/cli.h           |  2 ++
 multipathd/cli_handlers.c  | 28 ++++++++++++++++++++--------
 multipathd/fpin_handlers.c |  4 ++--
 multipathd/main.c          | 18 ++++++++++--------
 multipathd/main.h          |  3 ++-
 multipathd/multipathd.8.in | 13 ++++++++++++-
 tests/cli.c                |  3 +++
 12 files changed, 59 insertions(+), 20 deletions(-)


base-commit: 7eed0b537d71a4a13a7853cccea975717ba108a6
-- 
2.56.0

