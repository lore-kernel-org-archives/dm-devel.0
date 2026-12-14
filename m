Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269018;
	b=LDYIzliaqb0wG8eFyqtNtnvdXjgAXoTYyUUGJ10IIIdlUHz3+3H6lhH+y1rteM8bQtY3
	 ErqwDLJx4mKh31XonCiozaP3+otAk1SZyGgIC+g5gbLgPdtV2CM+g73yPyrna7Cm60YLm
	 +z/7uWo+/Tyb1/VwHkgA1heZz2VRwxVcHNzEvr6yMfP8xlacoAzCf174D65qwuV7wKOfz
	 I9oY2Giwa+C+Ge/Ci/WNUAZaLpkzDGDipoRaV7qHoQq9NuhTmx4vtPVpxWJ3qR0+29X+2
	 JErlIuDjVKfrLhmL59vVjoIf5tFqOFb/RLWDhGXuxK4l686lmTaSlf021HImfJB3vKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269018;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=fZHEAycfUvv5OiHGOhleunBmknALEzSud/u1D3BKouE=;
	b=vt6BOsISJcJL7sYiDsyIE/Rf3tVjsCTw3IeyjtlOoqHHSS4DXAL7xraynAZ3RgC62N0G
	 hQrDWMtfvkQ5qWLplTXzhJBnP5oG63TuTSWSXBX4JZWDf7nmbKhE6wdASB7GyEM/8uicj
	 QIalWhtuJcI+p0A7f2ZEzoZXEu+QKJdOaAkyGy7LWVpJ+fIDKE+TC5OjRljN/Vp9SZ60M
	 kcYXn+cVsL0XxiKIYSgkuWPg8O2k/wuKnkDbLOcbqR6DG0tfCDMmpeSw7K+2z9838Y84K
	 i2MU0JcJklDnQsgsAWkZQy5M1VubBNVZwYgSRH2isfkO3IRb3HfkPyLABtQFhL20QEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bVe1WRpo;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94933606A31D
	for <dm-devel@lists.linux.dev>; Mon, 14 Dec 2026 17:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94933606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bVe1WRpo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797269016;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=fZHEAycfUvv5OiHGOhleunBmknALEzSud/u1D3BKouE=;
	b=bVe1WRpoZrL1RQn5ixldwUq6N9pQV+TQ0N1K8QKEnz1CyZqU5TjZByy/U06vI1EhvIfeU+
	KDyDAW39pe7ZdaVjTnqiQRNVQffdb39NNIKdJfSMYf0AP2O+8Kj8Kq4Z38Lt6XsXCT4FK6
	kJGVQ/I2u2n3rLQg3Ttyv2R4+faRxvc=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-583-FGUL4v6EM_KEbvCNwrHoWw-1; Mon,
 14 Dec 2026 17:23:32 +0000
X-MC-Unique: FGUL4v6EM_KEbvCNwrHoWw-1
X-Mimecast-MFC-AGG-ID: FGUL4v6EM_KEbvCNwrHoWw_1797269011
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6A20919560B4;
	Mon, 14 Dec 2026 17:23:31 +0000 (UTC)
Received: from gandhale-mac.redhat.com (unknown [10.67.32.15])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id E41D91800447;
	Mon, 14 Dec 2026 17:23:28 +0000 (UTC)
From: Ganesh Andhale <gandhale@redhat.com>
To: christophe.varoqui@opensvc.com
Cc: dm-devel@lists.linux.dev,
	bmarzins@redhat.com,
	mwilck@suse.com
Subject: [PATCH 0/1] multipathd: allow flushing reloads to refresh queue limits
Date: Mon, 14 Dec 2026 22:53:25 +0530
Message-ID: <20261214172326.75443-1-gandhale@redhat.com>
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
X-Mimecast-MFC-PROC-ID: 6JkQd40mSeqmcwZS3AfE7TVMSOxxaw-sDwPrpdKRoMY_1797269011
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

A normal reload preserves the multipath map's existing queue limits.
After a queue limit changes on an underlying path, users currently need
to recreate the map to pick up the new limit when the map size stays
the same.

This patch adds `reload map <map> flushio` to refresh queue limits on
an existing map using the flushing reload path shared with resize.
Plain reload keeps its current behavior. The man page documents the
risk of failing queued I/O, and a parser test covers the new command.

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

-- 
2.56.0

