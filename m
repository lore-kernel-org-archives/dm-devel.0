Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919345;
	b=CPWXui4bMlW3sU3YNdXAD19rtMJhNB6ittxZlMWdT9ozkRoYJkATzvjP8hY304YaoBWi
	 Xoj+0jvIZ5Tqg7v8AMpAfe5W4wvY9o5zdWfoTUyRI0CBf3Xp2k31VsxfDNHgfm8qVoxSq
	 1ktN9EMGX0wXfctK+d2quWloZzt6J6d51KIGqMSkP7x60FHL+hEK9ups/b7wMGLCHajvF
	 +8XVmxdjhwRWBQVikcGApzN8Vl1OHE0jGT3bqHoGvveIEvm9879wQP7frVFfBSP99YOrk
	 3BnnZW/glq4sgVtT2HdeV84heVwKRcQcw4zDbQ76gvUMXN9xYSK/2uNUXIDEfKzofyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919345;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:cc:Subject:
	 In-Reply-To:Message-ID:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type;
	bh=AhBhhfNGKPvymGzakm7oWt45MeBmnk0utOYv6Gr1dpE=;
	b=JO1nZ5kBUxo7scTYwS3SsP59pzMA4sqqfTlynFDUTTj9tVsiH+ytOOoZ0MTo12EQQipg
	 3W8e6KRPdmKWFtg4ZSTTwBt/uHsOMmo6dN7nmkSoeTGM7IRXBg8R9azIPmYgchmbnBnPi
	 2wPxSL75BrPFECqoDILdbWMlR2YpawlI9tPAAjl/5/bGX0/3VWXTUC/Bn335qCZBIfbPS
	 fjS0u0BQC8voAYt3aGZp0XdVjXq93+Ilehfyk5ZcKq019ZrnVqo93aP1ANaWLdXC5Suv0
	 TTdmu1icOvMeJg39JYLrmqT7Um9mToW1G384HF0zu8Xj9oPtuStx4Cl53kygSqCK9Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EgvvBcKv;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629D0606A325
	for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 16:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 629D0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EgvvBcKv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796919343;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AhBhhfNGKPvymGzakm7oWt45MeBmnk0utOYv6Gr1dpE=;
	b=EgvvBcKvvT8c2gTuMg3fP8AqzsskkZQAcl9kGXGcXHc040aktBBpGKeXIc5jmr13Nr/SBW
	/z94bxaqUq3eXljXkQcpCL+35kRasQGHoJlgianVrQuiGC8ju5plJF1P7o4vhQAKQDXMoI
	DsYpesDKAHefQDfGVNFHi57/m6cj8yU=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-505-6_zxck5IOxWxKKU6HhUkmg-1; Thu,
 10 Dec 2026 16:15:41 +0000
X-MC-Unique: 6_zxck5IOxWxKKU6HhUkmg-1
X-Mimecast-MFC-AGG-ID: 6_zxck5IOxWxKKU6HhUkmg_1796919340
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id EDA6B188992B;
	Thu, 10 Dec 2026 16:15:39 +0000 (UTC)
Received: from mpatocka-thinkpadx1carbongen12.rmtcz.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A8BEF18009B5;
	Thu, 10 Dec 2026 16:15:38 +0000 (UTC)
Date: Thu, 10 Dec 2026 17:15:36 +0100 (CET)
From: Mikulas Patocka <mpatocka@redhat.com>
To: Ming-Hung Tsai <mtsai@redhat.com>
cc: dm-devel@lists.linux.dev, Ben Marzinski <bmarzins@redhat.com>, 
    Mike Snitzer <snitzer@kernel.org>
Subject: Re: [PATCH 0/3] dm: remove the nested dm_dev_ref list
In-Reply-To: <20261203191803.33349-1-mtsai@redhat.com>
Message-ID: <2aeecc0f-01a1-fffe-e21a-f243c806a6d2@redhat.com>
References: <20261203191803.33349-1-mtsai@redhat.com>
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
X-Mimecast-MFC-PROC-ID: YF6O85WESb4dY7SuEXdCFu-cdJF4gs1rBsdz1bwHggA_1796919340
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=US-ASCII



On Fri, 4 Dec 2026, Ming-Hung Tsai wrote:

> This series simplifies the device list of a dm table. It replaces the
> nested dm_dev_ref list from commit c834161ded1a ("dm: fix
> use-after-free when dm_get_device() widens the open mode") with a flat
> list, one dm_dev_internal entry per device and mode. This removes a
> second allocation per device and the nested loops in dm_put_device()
> and free_devices().
> 
> This approach mirrors the idea in Ben's earlier proposal to allow
> duplicate entries [1].
> 
> Patch 3 is optional hardening that enforces the rule patches 1 and 2
> rely on. All in-tree targets already follow this rule, so patch 3 can
> be dropped if it is not wanted.
> 
> [1] https://lore.kernel.org/dm-devel/auTrLIW1sH8dOf3H@redhat.com/
> 
> Ming-Hung Tsai (3):
>   dm: build the table's device set in dm_table_complete()
>   dm: keep one dm_dev_internal per device and mode
>   dm: freeze the devices list of a complete table
> 
>  drivers/md/dm-core.h  |  12 +++
>  drivers/md/dm-ioctl.c |  15 +---
>  drivers/md/dm-table.c | 168 ++++++++++++++++++++++--------------------
>  drivers/md/dm.c       |  20 ++---
>  drivers/md/dm.h       |  18 +----
>  5 files changed, 114 insertions(+), 119 deletions(-)
> 
> -- 
> 2.49.0

Hi

I committed the patches, thanks.

Mikulas

