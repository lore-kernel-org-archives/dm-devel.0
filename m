Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325503;
	b=WhEbtE2CiYmKWmceTM8HS80oWgznDOj/TZHyloCfrtqqUXJnQJr7qndP1gK3bd/I4XCs
	 6X/3OowlR0j4SGsLlDYPwEJw+Dm3Fs27idrcEGJZEVd3WXJz8jXatw2IVO/SqvNX2FmHg
	 r/TzZ2Ik5DUHGDPKeqbkJeqmk5fZBj47XIRrHZMhmpASvHbD9puN9NREKH0UV8vp5WOsc
	 azt77sxBgRpq/frXBkpZOG2dK1FnFAeHHIc9LSV8vQUqMJcwn66UN7cHYwinZTU01oY4Y
	 3Ed5iOxouH5QYkKML6P2UOmy/wg8rhS+WKjEwfwAmGoAgmPA9rgKRmpLnG4JWV1z9mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325503;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=WwsU7MOzArbOPkXzOnage1Ng/QpO4+mghOLJvvtHMXo=;
	b=nJ3KagL+0NgozXoFQZNBHBb1Wml1pG9cj0z1F8v3Vtq2Vbk8IqqoMdzl2GDwl5sQ2360
	 dcA0qCWddNZAadH5nLixEh0jyKb83ST2dUMksS6VBWG97aIMO92lSUsPEuSzq8JKQr6vT
	 bgwCGEQhp0XWUu+WK0sTpn9zjkO9XARB/QKpiCBowJMemlK6x8e+pnQbhWQMsA4DgsFBN
	 RenoBm4Z8HlYKIRnebR9m9KT00DbnFXe/r2gbjvrSimvRYqWkE1byjijewt/p7ihfm3m+
	 9mSEYu7ZiojCt/EE6SX5jNoU1Zd2nXw2ReLXPMfFSP+gTbzoZpihyJXEAlpv9JV9ZCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Maq9D9gb;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958E5606A692
	for <dm-devel@lists.linux.dev>; Thu,  3 Dec 2026 19:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 958E5606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Maq9D9gb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796325502;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=WwsU7MOzArbOPkXzOnage1Ng/QpO4+mghOLJvvtHMXo=;
	b=Maq9D9gb29u9WH8j9OCVrih2GRnRLoZj04rs9SeXu8EFTnx1g+DoF8CcHvSV6QeQloU5ZD
	evdveI1sNhFgWVa/n9krBlDNLK778r5Gg2PAZnmeqkG/X2b4g+qaV3gu965/Z7yIRYOVlx
	cpgbLJW88ZFss1EAa8bz654N635JJ+s=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-272-iNOnRSWqOASsxrIxSTqv7g-1; Thu,
 3 Dec 2026 19:18:19 +0000
X-MC-Unique: iNOnRSWqOASsxrIxSTqv7g-1
X-Mimecast-MFC-AGG-ID: iNOnRSWqOASsxrIxSTqv7g_1796325498
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 3C4B81905540;
	Thu,  3 Dec 2026 19:18:18 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C9496195605B;
	Thu,  3 Dec 2026 19:18:15 +0000 (UTC)
From: Ming-Hung Tsai <mtsai@redhat.com>
To: dm-devel@lists.linux.dev
Cc: Mikulas Patocka <mpatocka@redhat.com>,
	Ben Marzinski <bmarzins@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Ming-Hung Tsai <mtsai@redhat.com>
Subject: [PATCH 0/3] dm: remove the nested dm_dev_ref list
Date: Fri,  4 Dec 2026 03:18:00 +0800
Message-ID: <20261203191803.33349-1-mtsai@redhat.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: YW2MJ3MwdVS8Eu13VoASRkiu1vE4e50uyzg8VWSWfPI_1796325498
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

This series simplifies the device list of a dm table. It replaces the
nested dm_dev_ref list from commit c834161ded1a ("dm: fix
use-after-free when dm_get_device() widens the open mode") with a flat
list, one dm_dev_internal entry per device and mode. This removes a
second allocation per device and the nested loops in dm_put_device()
and free_devices().

This approach mirrors the idea in Ben's earlier proposal to allow
duplicate entries [1].

Patch 3 is optional hardening that enforces the rule patches 1 and 2
rely on. All in-tree targets already follow this rule, so patch 3 can
be dropped if it is not wanted.

[1] https://lore.kernel.org/dm-devel/auTrLIW1sH8dOf3H@redhat.com/

Ming-Hung Tsai (3):
  dm: build the table's device set in dm_table_complete()
  dm: keep one dm_dev_internal per device and mode
  dm: freeze the devices list of a complete table

 drivers/md/dm-core.h  |  12 +++
 drivers/md/dm-ioctl.c |  15 +---
 drivers/md/dm-table.c | 168 ++++++++++++++++++++++--------------------
 drivers/md/dm.c       |  20 ++---
 drivers/md/dm.h       |  18 +----
 5 files changed, 114 insertions(+), 119 deletions(-)

-- 
2.49.0

