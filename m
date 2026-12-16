Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424487;
	b=leC2IP+rXaWft4BrCVOPDDsV4qnbDa9zNQ8SmUpfkuvpclrc5jwBc1XAntCRv+wqwV+G
	 w8/GJ7imgf/CoYqs57LGZiAVyfH3AUy2T0DA5/eWJ/z1eirwhRykSGYOzHvqLO0wRLyem
	 k9WooKAEXs2ynItSaNxE5C7qAvbaxGJi2GgEkAV3dqUGMfvgKjVfnDMyBeiBTlkmlTpcO
	 w5Rev30RbH7v+doX/e+US3qFNbS527PjatSrlnKy6QOIgVmLaG+m6GhekMQLZo0PnKGKC
	 xxcpwD7ozis1IkRt/UZPBEcSTOONbBSoDML4K0kQoFBKmtf7st9loFlW+xhowCQSR5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424487;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=tNRd4S5adRWYBg2vME9wMAvs69cZr9+m5X70XOWy9TI=;
	b=4BCe/4qUOPggqLYlXmmNLrd+ltgTylgGFQh3quL5I7LRmwqiZMxGP+tIaU1+XN/CNaWI
	 I/VLpwewINTvk3BsbzKclsYbGlo5UQHEIVFByrm1EiY/W+gXABcLVVCtSPG/7jCe2Vzm6
	 vnJbk7ZD6tl//ceKxa2oLrr16ycflgfa36q1G+9HxEf4yU6zH+2L7dL8WQQP17so26Owg
	 WKakOn8aAbZlyrpAfkO95D+GHjQL+8WFUCmSFezFrdscvHwqW9VOsCUCHs2ljiLYXPwkN
	 pJOGiGdZD8XECWj71PUg1QputgBvAD6qZElJsgAtNbK/BDlWSBshbNS5Iwg63NDcHdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=axBW2pyk;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B65E606A31D
	for <dm-devel@lists.linux.dev>; Wed, 16 Dec 2026 12:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B65E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=axBW2pyk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797424486;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=tNRd4S5adRWYBg2vME9wMAvs69cZr9+m5X70XOWy9TI=;
	b=axBW2pykrPzkjuLqjdRwd07uz2nxfHoeSgdhckDFNVK6lrklV0f3OvvW2PHXKjZVSZEbeM
	v2F3E8uGl7fCg3+LVBlTQ+DQwCV0gmo9r6en1ft7bMPymexyNLk3ezwm/c+g2RLKTB/fKx
	PeAO7+WkaY5ooCARoco2/rfsuWohUB0=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-96-jORkjjVAMmSowt_Cat8lGQ-1; Wed,
 16 Dec 2026 12:34:42 +0000
X-MC-Unique: jORkjjVAMmSowt_Cat8lGQ-1
X-Mimecast-MFC-AGG-ID: jORkjjVAMmSowt_Cat8lGQ_1797424481
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6E4CB19560A7;
	Wed, 16 Dec 2026 12:34:41 +0000 (UTC)
Received: from gandhale-mac.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 5837C30010E9;
	Wed, 16 Dec 2026 12:34:39 +0000 (UTC)
From: Ganesh Andhale <gandhale@redhat.com>
To: christophe.varoqui@opensvc.com
Cc: dm-devel@lists.linux.dev,
	bmarzins@redhat.com,
	mwilck@suse.com
Subject: [PATCH v3 0/3] multipathd: add interactive help and version commands
Date: Wed, 16 Dec 2026 18:04:34 +0530
Message-ID: <20261216123437.19289-1-gandhale@redhat.com>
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
X-Mimecast-MFC-PROC-ID: l4aX3MgM4xvfPVguUHs_yDIUzwbyXNVGYc_Kx4QZ2VQ_1797424481
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

This series combines the flushing reload and interactive help and
version patches. Apply patches 1 through 3 in order to openSUSE queue
at 7eed0b53. No earlier series is required.

Patch 1 adds reload map <map> flushio to refresh queue limits on an
existing map. Flushing can fail queued I/O, so plain reload keeps its
current behavior. Patches 2 and 3 let any user list supported commands
with help and inspect component versions with show version.

Changes since v2:
- Combine the two series and rebase the CLI patches onto the updated
  flushing reload patch.
- Remove the ? alias and test that the parser rejects it.
- Log help and list version requests at verbosity 3.
- Document non-root access once in the socket permissions section.

The full test suite passed, including all 52 CLI parser tests.

Ganesh Andhale (3):
  multipathd: add a flushing reload command
  multipathd: add an interactive help command
  multipathd: add an interactive show version command

 libmultipath/configure.c   |  1 +
 libmultipath/configure.h   |  2 +
 libmultipath/print.c       |  2 +
 multipathd/callbacks.c     |  5 +++
 multipathd/cli.c           | 11 ++++--
 multipathd/cli.h           |  7 +++-
 multipathd/cli_handlers.c  | 77 ++++++++++++++++++++++++++++++++++----
 multipathd/fpin_handlers.c |  4 +-
 multipathd/main.c          | 18 +++++----
 multipathd/main.h          |  3 +-
 multipathd/multipathd.8.in | 27 +++++++++++--
 multipathd/uxlsnr.c        |  3 +-
 tests/cli.c                | 15 ++++++++
 13 files changed, 148 insertions(+), 27 deletions(-)


base-commit: 7eed0b537d71a4a13a7853cccea975717ba108a6
-- 
2.56.0

