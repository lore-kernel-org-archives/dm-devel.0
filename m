Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423921;
	b=Fdp76K86JfyHL1Qz/q0j6yfJ/mP8EBp/EhQcvoDg+XHR7DTdSKe9wzlVwO0yO6Yy7Xf7
	 ClQrG1mKg7CDdyE2vXCka/177O+3wEPpirGqiDzwP5uoeljUdyU0MRBoWpWPDcALmWHlT
	 75MxfmJSCzA3eAzG2+71fBARhzaCuO7KehFg7A/br/cXK5phFeAuQsHhDC9zoQHeq1Ii4
	 UnPR59UCr6/pYRIIqv4G5OZxpvp3X9JfA/jwrNIhJfKc1wvdiMPrl0MwuAYEDmP1/YWyG
	 KN0poJD2Bf/inEv/Imm2YRl1QqMeSKX76wTaybtLVbD12j/6HD5T0hshaQIkd/VOHnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423921;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=UjJQ7TQxdmnWPBxqiz8r9+mFqvKnJ3Z4d1bRb/Gr+WE=;
	b=X22xw0lgz3lrulZVAjCuH3AhuNdWv+d8/eo7UDkiL/qU99nslKtLI56+7+Vjt/xso67F
	 07JT0xne48JBJg1s/X5UKDK7upap1KRnQMtyXzLRyJbeCNZ9npKjx0Xtgcm8qBdX8/eLN
	 rcatAfnukFcazMJUpymxce3f0Xy+IX+OPIrcYM6ExT5lDUbOhLKNc8swiuXcpZyuWMucP
	 xGx7S4gKtoOC8MtsWtE7QVaPC4/PaX6bh/tuX11FyL/pa4Pfu6FdjWvfLrTsZ3vsje171
	 sOjWMimg2YjzLvd1EgeL5JDAsTK9j2hLA30hV1aqhE3Zl7GKgcXEyB81XlEfoAUU1ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ME3Gkz1r;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55A7606A31D
	for <dm-devel@lists.linux.dev>; Wed, 16 Dec 2026 12:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B55A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ME3Gkz1r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797423919;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=UjJQ7TQxdmnWPBxqiz8r9+mFqvKnJ3Z4d1bRb/Gr+WE=;
	b=ME3Gkz1r+G6acmx0LZZKrdEV12l39TVj5YCkGNxkc/vR4itc1+/SCspXQrog6ihoNHXayu
	S3IVaYrNlJ4TWpUYmTgSKMmi8z3QPsTeZuLIILwDg5crKm/M9Bw3DFh6WqMSbEzw6PKQQn
	D17cHSBWWssUpLcXiwHI0zFlgm4i4/s=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-450-3Es4LcbyODeKF4Jj5z6LRg-1; Wed,
 16 Dec 2026 12:25:17 +0000
X-MC-Unique: 3Es4LcbyODeKF4Jj5z6LRg-1
X-Mimecast-MFC-AGG-ID: 3Es4LcbyODeKF4Jj5z6LRg_1797423916
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6CEF819541A8;
	Wed, 16 Dec 2026 12:25:16 +0000 (UTC)
Received: from gandhale-mac.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id F27E31800286;
	Wed, 16 Dec 2026 12:25:13 +0000 (UTC)
From: Ganesh Andhale <gandhale@redhat.com>
To: christophe.varoqui@opensvc.com
Cc: dm-devel@lists.linux.dev,
	bmarzins@redhat.com,
	mwilck@suse.com
Subject: [PATCH v2 0/1] multipathd: allow flushing reloads to refresh queue limits
Date: Wed, 16 Dec 2026 17:55:10 +0530
Message-ID: <20261216122511.19058-1-gandhale@redhat.com>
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
X-Mimecast-MFC-PROC-ID: zHW7Hz_dfqdVJUZsOhQ9nUy_q7LJnB422NpKe8e5jWM_1797423916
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

