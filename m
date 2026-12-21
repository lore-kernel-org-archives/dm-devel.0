Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872157;
	b=k7QU2SBZ3Gkd1Vp59WminYkYx1IZPXp18Wrev7WDlC7ar1fczkUNgidDW+MeodRT/sb1
	 rW17sSb0nktvkiMDaK7NZ0QevQJs7E0Qx9oUdlD69Z5gMwJMWvkMd2SJU+Ww69Alik61S
	 5uDrT7eYz+ZwYvGGtypf/V0WyOld4wa+v7VNSfDoHI3FxAebX/IZSyTwP4epo6Xdm4JtE
	 bup3YQRdAheathPpp9MtOP2CdXwcg+1sPSHLTvUeEqcZjJFLz8o2QZOSQ4Hj2U0kOm3ub
	 Y3bJhOZ8D4P2vgA8sEb2TTI1+2gxjBg/4YaJ3bT/enf7VwY4tjGljdj/f/l6Rlt/0mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872157;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=FwcVX+UVbUUDavg5PO5mUAUiqF//k31TOipXZDXAfgw=;
	b=akjDPs+2BkPpylZ3uFY8EfD+FR3zpawhmA0tA5J+0HxdGI+saDHT2IZbE6vDZECHw/aA
	 /SrQbeuE9Fptz/+R8RbWHVTFKxBTFO6aRpzpYthgC1RxK1i9dmAMiRDOlftCsQniHXw1O
	 88s6Pbuceqy9WeNOuuMRIbe6bIvYLSCZu+aWYBvHoJ5wzm4N/l43Als08e6SsVCGj9zuU
	 zD2OO4V6kj7ML+gGjvFLrsxdu9/uOwSpwU8hjn6K8C9UGfabkMEGRinWJf2HvLZPMggSR
	 oYs3XikbF6WWch0ZjLde/vpropkdcgrreS1OxTSGhFp9joaQt2o/2R87suQrYqttqBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bQ0yjDzI;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0D0606A31A
	for <dm-devel@lists.linux.dev>; Mon, 21 Dec 2026 16:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB0D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bQ0yjDzI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797872155;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=FwcVX+UVbUUDavg5PO5mUAUiqF//k31TOipXZDXAfgw=;
	b=bQ0yjDzIYztjWFV8EdMvvLsVk3GP/vzpNAlwuJ4dbLOLI84VBZPFhg/2VVOk3Sf8q9hfUv
	wQnDeNd1PEq6wvwSGDM0DZYPKoxj6OTSQZXxqq/JhIp0K9htpoviiS540LenqpNbuQUe6o
	v38KiprL08g7y0Y/Qy9qK/D4/H2odmY=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-201-ivza_vrONlmJw59Csd4IVg-1; Mon,
 21 Dec 2026 16:55:53 +0000
X-MC-Unique: ivza_vrONlmJw59Csd4IVg-1
X-Mimecast-MFC-AGG-ID: ivza_vrONlmJw59Csd4IVg_1797872152
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 70D591956041;
	Mon, 21 Dec 2026 16:55:52 +0000 (UTC)
Received: from gandhale-mac.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 768A01800257;
	Mon, 21 Dec 2026 16:55:49 +0000 (UTC)
From: Ganesh Andhale <gandhale@redhat.com>
To: martin.wilck@suse.com
Cc: bmarzins@redhat.com,
	dm-devel@lists.linux.dev,
	mwilck@suse.com
Subject: [PATCH v3 0/3] multipathd: add interactive help and version commands
Date: Mon, 21 Dec 2026 22:25:44 +0530
Message-ID: <20261221165547.39982-1-gandhale@redhat.com>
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
X-Mimecast-MFC-PROC-ID: Qn_nICe76zIfLnR3803a2b5GuvfwdFLaPa8IFgOtWcI_1797872152
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

This series combines the flushing reload and interactive help and
version patches. Apply patches 1 through 3 in order to openSUSE queue
at 7eed0b53. No earlier series is required.

Patch 1 adds reload map <map> flush to refresh queue limits on an
existing map. Flushing can fail queued I/O, so plain reload keeps its
current behavior. Patches 2 and 3 let any user list supported commands
with help and inspect component versions with show version.

Changes since v2:
- Combine the two series and rebase the CLI patches onto the updated
  flushing reload patch.
- Rename the reload qualifier to flush and register it after pathlist.
- Refuse a flushing reload when the map has no active paths.
- Use reload_flush consistently in logs and action output, clarify the
  queued I/O warning, and match test registration to definition order.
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
 multipathd/cli.c           | 11 +++--
 multipathd/cli.h           |  7 +++-
 multipathd/cli_handlers.c  | 83 ++++++++++++++++++++++++++++++++++----
 multipathd/fpin_handlers.c |  4 +-
 multipathd/main.c          | 17 ++++----
 multipathd/main.h          |  3 +-
 multipathd/multipathd.8.in | 26 +++++++++++-
 multipathd/uxlsnr.c        |  3 +-
 tests/cli.c                | 15 +++++++
 13 files changed, 153 insertions(+), 26 deletions(-)


base-commit: 7eed0b537d71a4a13a7853cccea975717ba108a6
-- 
2.56.0

