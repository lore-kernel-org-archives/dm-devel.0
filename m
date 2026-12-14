Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268441;
	b=EhsG7IVDYIhnItsrrwznv1CmOX9jwzyh6gPQIrZ22flE8m9dn/R/6YSc72RVpWvSsgtI
	 Ugsjy6W/k1CjIkvwWnq3+GPWm9I4CIA7DmsHv4dk2OUsJDSvxDCfrm7BNdlRx05K0YdmO
	 mht4qW2BM0BpdWwfXXxoFpt/k7nuBdF/fG0IuhHMa2VBZM6Tu440DmG+DFUXrADpKaViN
	 mse8M0z8yz+WYx6BKvQiToOXbgj3zWPU5toRigjL9A3dkqcMWnfD3bpEplIyHra3v7GZT
	 576+RTUXGYT5Y3KUSFLTYN+S2HDJoc1ZH9Q0luodLGEqygMscGDuCtBnoRb2/UHahNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268441;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=8U5NKur0+lSckbpU3xaLxBT4pvozqEkH9R5R3eu0fZM=;
	b=luvz9siDSTlCBonxxFQi+KmxTJHbwcT1ExzbSMaUXU/WmxRZfnc0SF9WtmPoBAcUZQtv
	 gDr4/krh7guPzPjwCtaWBt1tCnPQm7A9B30GCJm4FYyuny9IgGU6ahxDKe8CfmFJPw+SX
	 YF6fCOoPForicgvnh3ErLud24uKFc0E9iKD8wWadzS5PBKAPGEGNrDuW1Kns8O4N869OI
	 y8yDSaK2d+1qKgRr4fctGWMiL34RBuyIcO2Qc6PzVYTMBZfbujma3AWbDk7P58baH7m70
	 5XxoJybvkb48F7iIrTuMxoPjdHeOQtF2PEmoeLutkzJEic/5BnX7OHaYb3Cd8CPoOCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ejmqOXss;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760BE606A31D
	for <dm-devel@lists.linux.dev>; Mon, 14 Dec 2026 17:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 760BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ejmqOXss
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797268439;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8U5NKur0+lSckbpU3xaLxBT4pvozqEkH9R5R3eu0fZM=;
	b=ejmqOXsscJw5gXUOVTiA5+vLnnOdVoy7XdiIVGpTk4mmnRM887vPSC10m8nWBMk+GJVN/3
	ixlnKbw1fmjg/bMBMHWHi1RN6zgOPVBlehkMIhZK6Mb/6lB0ODk56vdIVjJs2j8+QZuJ2P
	k7boCxgQB3WTC69RHowGp+hgeqnkXCE=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-416-NUTkxpfiPwWivo7kzcqCRA-1; Mon,
 14 Dec 2026 17:13:54 +0000
X-MC-Unique: NUTkxpfiPwWivo7kzcqCRA-1
X-Mimecast-MFC-AGG-ID: NUTkxpfiPwWivo7kzcqCRA_1797268433
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E7F6B19560AD;
	Mon, 14 Dec 2026 17:13:52 +0000 (UTC)
Received: from gandhale-mac.redhat.com (unknown [10.67.32.15])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 098A91800257;
	Mon, 14 Dec 2026 17:13:49 +0000 (UTC)
From: Ganesh Andhale <gandhale@redhat.com>
To: christophe.varoqui@opensvc.com
Cc: dm-devel@lists.linux.dev,
	bmarzins@redhat.com,
	mwilck@suse.com
Subject: [PATCH v2 0/2] multipathd: add interactive help and version commands
Date: Mon, 14 Dec 2026 22:43:40 +0530
Message-ID: <20261214171340.75333-3-gandhale@redhat.com>
In-Reply-To: <20261214171340.75333-1-gandhale@redhat.com>
References: <20261214171340.75333-1-gandhale@redhat.com>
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
X-Mimecast-MFC-PROC-ID: fElBPDvnenpz_EFVFUZNJBCgbmicp0LzvR6S8Ef_62w_1797268433
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

This series adds help (also available as ?) to list the supported
multipathd commands and show version (also available as list version)
to report the multipath-tools, libdevmapper, kernel device-mapper, and
dm-multipath target versions. Both commands are available to non-root
users. The version command prints unknown for unavailable components.

Apply this series on top of "multipathd: add a flushing reload command"
(908e947e). The flushing-reload patch assigns key 85 to KEY_FLUSH_IO.
The version patch adds KEY_VERSION as key 86 after it. Please apply the
 flushing-reload patch before applying this series.

Changes since v1:
- Rebase both patches onto the flushing-reload patch.
- Restore the exact do_genhelp() error check and remove the extra blank
  line in the help patch. Add Ben's Reviewed-by trailer to that patch.
- Clean up the version callback and parser test formatting.

Ganesh Andhale (2):
  multipathd: add an interactive help command
  multipathd: add an interactive show version command

 multipathd/callbacks.c     |  3 +++
 multipathd/cli.c           | 11 +++++++---
 multipathd/cli.h           |  5 ++++-
 multipathd/cli_handlers.c  | 45 ++++++++++++++++++++++++++++++++++++++
 multipathd/multipathd.8.in | 12 ++++++++++
 multipathd/uxlsnr.c        |  3 ++-
 tests/cli.c                | 12 ++++++++++
 7 files changed, 86 insertions(+), 5 deletions(-)


base-commit: 908e947eea7139574887bdeea334da28b80813ff
-- 
2.56.0

