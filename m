Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797043717;
	b=L5UqxPi48cQaCGApERLFtMipWqUDK4lCjoPBcEyPEGMplCjCbD1+H5g3/sJCNWmFo1YR
	 wHUEDGptxyCIb8iSUltwNxnqp8nWuy/X3MluFG3U7YYJzpk78VXh+O8aoGaf4ECHajYa4
	 MoLzaFfcOqKmpdPK+x5DLakJTCwh+tw9aBqt2ff5OscgR1SyKuam4LSLXzaHEYIMOPl5V
	 42JaZN+ztSjp9r06P+tbqPQKzqeUo2oKTGv+qC89AvE90DScNDr8q49d6eVUDslAbQcvS
	 ov8ll6x37PiFXVPLcofo7akUFsAWHo9Txjg2FB1I6rm3dGomGWKWOMeAC+HDM4cdtPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797043717;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=P6rfyj77Ke9fE9udahyRisoSascfWBsw9DiR3rbamBA=;
	b=QGPlWhVQJajyQBuFBQhqq603mQK9bdQEOmuBgWvIFwd5d635uQ0iAHoSCBTsluJkn2Vy
	 Hsn3KkaBG/+c8hoItGKl5to60KFdCuTw6SWl8Zgb8LjqAtEPcKpu9YFkddFJR5ih9KB/a
	 OE7emRXjYQZUjLLHmMmMEjVcrsCLNXaR7/de2Uj75u34NULSmT9fq2suwjgDXSuC22p/w
	 eqLjcWCe2hjYNc/stsMb8yarBK4Gi1QksuTUxHURBF7eYh4aHPsC/vrm5NC9Zt0beiP6Y
	 dMjZegLVsAQr55R7VbyYeatWdoKGUfVKADbaGyEbizDBh4WSES2gW5Wsdqmn3ycWljA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CsoceTdO;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D10F606A32F
	for <dm-devel@lists.linux.dev>; Sat, 12 Dec 2026 02:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D10F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CsoceTdO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797043715;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=P6rfyj77Ke9fE9udahyRisoSascfWBsw9DiR3rbamBA=;
	b=CsoceTdOmn6LtG0/MSTo0DB571dVlhJ4xngEMDXEdrcWX+25ElJOeVkwQ4IJque3mp0U4+
	M+GjDyurPBQpnZ72jyB1xE3aVe/2zpnw2sl4Evsgq13KEcG4t9N4zKOhR6bkvegtKgJfTw
	UokGZy1ZXwNE6DVFNDribsyKsnUXvCU=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-111-hZnCKfczNTCqKzZdcL9qdg-1; Sat,
 12 Dec 2026 02:48:30 +0000
X-MC-Unique: hZnCKfczNTCqKzZdcL9qdg-1
X-Mimecast-MFC-AGG-ID: hZnCKfczNTCqKzZdcL9qdg_1797043709
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9859C195608B;
	Sat, 12 Dec 2026 02:48:29 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 376F4180034C;
	Sat, 12 Dec 2026 02:48:29 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6BC2mSqC3355265
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 21:48:28 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6BC2mRRM3355264;
	Fri, 11 Dec 2026 21:48:27 -0500
Date: Fri, 11 Dec 2026 21:48:27 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <martin.wilck@suse.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>,
        dm-devel@lists.linux.dev, Martin Wilck <mwilck@suse.com>
Subject: Re: [PATCH v4 3/5] multipath-tools tests: add test for WWID
 unmangling
Message-ID: <axy1-xOHrTYmd_JN@redhat.com>
References: <20261210225456.142668-1-mwilck@suse.com>
 <20261210225456.142668-4-mwilck@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261210225456.142668-4-mwilck@suse.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: CfKgTXCIdTzOGyxHJI_5EY4K4dMVQ68unV_Pws0xgu4_1797043709
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 10, 2026 at 11:54:53PM +0100, Martin Wilck wrote:
> Add tests for the logic of the code added in the previous commit.
> Tests that fail with the current code are skipped.
> 
> Signed-off-by: Martin Wilck <mwilck@suse.com>

Reviewed-by: Benjamin Marzinski <bmarzins@redhat.com>

