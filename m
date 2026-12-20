Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797740190;
	b=YxiX0xR7iYOflhPF+sHrblQpmDTfAZcqgfa5B6/apuzqJ/+nnlTvDb8vKpFz/rKkW1Xe
	 JEagScai523v5XyRQPsx/TihP/jx3GH5NSEX3k0xIBdFQV2RULXNONgH+Fg8xL4zXx4zE
	 rWgMv4tQr2ItY25vtawELW1jNVDVqoKFLNPrpLSy68qZI1okMloKF2zhZzfNeaangTtnZ
	 CwtEA5i3W/ESUZKCq7NkTzIdtAi/sRShCCind9oaAX5vNbG8+fSpKjbXfR4m9xkp2s5nl
	 OQbqFYklKWMd/KDo0kzWVZpceLa38IVTKfAJyrR/UiX/ONlUaWveJV82M4c2qkt4osQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797740190;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=X6MxPLsvvK+l2wGj0njClvrOcmdeoh9M5ZcsYuQCZRc=;
	b=xnK8mVUoklXZev4tMz2b9cyVMqA3KUIk2uBh6bWt2vmg2oi8brN7AiuKEveuyvSaEGSy
	 2N5wQAh86lve4D6TPTJq6YHuU1TCx/ck847v+iuhqO25rCQEhQRzFD4+rMaJ253sBjDOw
	 idF3zGpxUd1HfVfswtRuVDn4ive2+wvLbEXqfdEivKdqWZLJDW0ynso644KCfUvBLYCNp
	 l63dMUvVICOzTudfMWFap+OOc30XN8tSdhqVOXMDouwFBpF8Vm5TG9FN4yrkgcZ2AA0/z
	 sqc/aMSBQ+6/BsX1HZl1c9wUrAMvRbH9juz6/CAEBRV/xDzqD2EbUAV2U51fwvoaNTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f9M+jBxd;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F40606A31A
	for <dm-devel@lists.linux.dev>; Sun, 20 Dec 2026 04:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4F40606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f9M+jBxd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797740188;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=X6MxPLsvvK+l2wGj0njClvrOcmdeoh9M5ZcsYuQCZRc=;
	b=f9M+jBxdQsNh7HITQq5woZ7DwD6/yq8U2aLCSfatlAvboPFqn7d7ZbZwFEvDmTor3Eszt7
	Q2BqhsFFCjWIMQRNSOj50mA5Rd+puPLJO6djoUft/M89Q5OFjVJvYfzqFSyTuU0+OGEQQW
	j354nC9dNuvPerqyr8HGC+JYpsjgrbc=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-204-wCvhuSomNVWFM3qBvSEqBw-1; Sun,
 20 Dec 2026 04:16:24 +0000
X-MC-Unique: wCvhuSomNVWFM3qBvSEqBw-1
X-Mimecast-MFC-AGG-ID: wCvhuSomNVWFM3qBvSEqBw_1797740183
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9312D19560AD;
	Sun, 20 Dec 2026 04:16:23 +0000 (UTC)
Received: from gandhale-mac.redhat.com (unknown [10.67.32.4])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 1D6F2180034C;
	Sun, 20 Dec 2026 04:16:19 +0000 (UTC)
From: Ganesh Andhale <gandhale@redhat.com>
To: martin.wilck@suse.com
Cc: bmarzins@redhat.com,
	dm-devel@lists.linux.dev,
	mwilck@suse.com
Subject: [PATCH v3 0/1] multipathd: allow flushing reloads to refresh queue limits
Date: Sun, 20 Dec 2026 09:46:16 +0530
Message-ID: <20261220041617.98382-1-gandhale@redhat.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: SS2NfS8kTusMWzjMLNl3w00EF-Ghc7exsVWS6sJNbEQ_1797740183
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

This patch is based on the openSUSE multipath-tools queue branch
at commit 7eed0b53.

Changes since v2:
- Rename the flushio qualifier to flush.
- Register the flush qualifier after pathlist.
- Reject flushing reloads when no active paths are available.
- Use consistent action names in log messages.
- Update the man page and clarify the queued I/O failure warning.
- Correct the CLI parser test registration order.

The build and test suite passed successfully.

Ganesh Andhale (1):
  multipathd: add a flushing reload command

 libmultipath/configure.c   |  1 +
 libmultipath/configure.h   |  2 ++
 libmultipath/print.c       |  2 ++
 multipathd/callbacks.c     |  2 ++
 multipathd/cli.c           |  1 +
 multipathd/cli.h           |  2 ++
 multipathd/cli_handlers.c  | 34 ++++++++++++++++++++++++++--------
 multipathd/fpin_handlers.c |  4 ++--
 multipathd/main.c          | 17 +++++++++--------
 multipathd/main.h          |  3 ++-
 multipathd/multipathd.8.in | 12 ++++++++++++
 tests/cli.c                |  3 +++
 12 files changed, 64 insertions(+), 19 deletions(-)


base-commit: 7eed0b537d71a4a13a7853cccea975717ba108a6
-- 
2.56.0

