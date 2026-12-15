Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317542;
	b=dzU2IHJ2GPrQuwWPWV9duzpO4EIQ9qYXjr3sANU7+X3BMaCt4Kx5MYDrxJvBU77Wy7y3
	 fDuFjtVBkilhKfTtTGk0dISwWso943yPZ7YgrpeE7nD/o+pxvKlnePqPIvnwjDaeQe9/8
	 0RXIiw6OVxtFbXtqWSH+RdPhNOl86T/i7Z6Rj78lRG1HvWhyAbebZ7zY5zo6IJqx/nHKi
	 tnKTC8KIWzEVr2jGkgioByNi7rbpfDzacIWex7CO6zxN4ZFix+inJdLr2SXd3ofuwY9iv
	 ydjDqsHpR44j6Wcr0mhrX4UY+3y+9onWgAvBeyZsGP2Rd08hRRlQ4vPHuujGVKqcCUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317542;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=UjJQ7TQxdmnWPBxqiz8r9+mFqvKnJ3Z4d1bRb/Gr+WE=;
	b=Lj2Dl/Si8hrlsEFk3DmKCKKTu6ouDY29GHpZ2Y8w0ENw/ngJlW+c1m1h8umxCdFlsHKq
	 xaSio00BwYDqQt/1pOEw1YCaPFuEUda4857UzkpXQQTopVF7W699gkPgXmXI4OubTPYYA
	 otThNgL96W80F8zbgsogN06EURyFReRxUrMlt0SMH393Q1lLzPZQQqKH+4j63LnogAzsS
	 dQF6kWSwclH+Slk/KeFHgeLdaF7WVE61FZeiZruxlHcuSj1VFFoqJ5wPVa5X8MTtdRd6x
	 y+oLKHE6/0qCL0BdhzjjZvDqP1dxoOQyIkoTPb92a03zM1eJWGH44kZqkni9bSbFyPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D+TBtzrc;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 049CD606A31D
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 06:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 049CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D+TBtzrc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797317540;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=UjJQ7TQxdmnWPBxqiz8r9+mFqvKnJ3Z4d1bRb/Gr+WE=;
	b=D+TBtzrcV2Q3RjVMB+3BWMITp2fP4VitaeaJjEaAXK1f6o5qZl+kyR6wggeg2n6LG+epQd
	8TxDKBHyRGWxUB5SuolzLiqQ1IYCP19p8tSg844bC1TQLUvzYQuTq5RGK6Ma9L3KJYzypQ
	oLMRoRpqiRftWa5tEHjoCjK+cUQKDsc=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-120-mTYUJz7BPdSQWJ4vaZJMRA-1; Tue,
 15 Dec 2026 06:52:18 +0000
X-MC-Unique: mTYUJz7BPdSQWJ4vaZJMRA-1
X-Mimecast-MFC-AGG-ID: mTYUJz7BPdSQWJ4vaZJMRA_1797317537
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7A8F8195608A;
	Tue, 15 Dec 2026 06:52:17 +0000 (UTC)
Received: from gandhale-mac.redhat.com (unknown [10.67.32.28])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D203C1956086;
	Tue, 15 Dec 2026 06:52:14 +0000 (UTC)
From: Ganesh Andhale <gandhale@redhat.com>
To: christophe.varoqui@opensvc.com
Cc: dm-devel@lists.linux.dev,
	bmarzins@redhat.com,
	mwilck@suse.com
Subject: [PATCH v2 0/1] multipathd: support flushing reloads for queue limit changes
Date: Tue, 15 Dec 2026 12:22:11 +0530
Message-ID: <20261215065212.81757-1-gandhale@redhat.com>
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
X-Mimecast-MFC-PROC-ID: mzwIlOIu05evcAinxMvBWcxb372XfsbDCLCF6JGs3aE_1797317537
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

