Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047028;
	b=1m2TniJWngYSkOadDgcelb4ih4t57Xk0i5hqsqfsli7JFcr0veuHOd7vWslI3/LP24g+
	 alzELdwEnuBhMcB1lW7jGzta8Yxj2g2rT0TX83gNmN4eGbkWtSwW9pz/hTJhZSCNNS/0k
	 Ea80RxTWTECDOR9DhordiJc8izECB50VuqRnrdTFCxtk5UCiBAVC3No41SAGpUBC6iE36
	 DJJ2bhQPNWSXMl664mli/OpWs+FzRqXwWHH7vxIa13OCctNHhn7iXZbY8ap/01fn423g8
	 FBBOYGhsVTOZhdXY79rAMlgqeVPgHyoneqid6TEmGX24lNKS0cercG9+Js6fLMX9+Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047028;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:cc:Subject:
	 In-Reply-To:Message-ID:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type;
	bh=zIj32VwThA4G+wPutZ5Md2QYJbyDQ8nJTB07NHSdtWk=;
	b=Kk01v4fAYc4pHUUiJOXSyrpg8FqUVKyFvuovmOWMI4mV8z5LvE1pntpyK3LVKd7pUWqz
	 1EBef/SAEdNcgkBXe5Sr7fAylsWxWkfrFEGZakbA2I/JtNcEe4pNf9LLQec8wBKhwRuJ1
	 Y/duUSCuqbtaUqw13pqBcIXtt2HTXe7ufaA9PWUg2Pfzg1ofX1J7JIgPrsH4Cs5zEpF7f
	 THcLh6fdbGwqWiKTwknOxmC2o6GDz7NuxJZ9E+weP4WatX1CmLrJtrC6ZSUqOK5L5JoA7
	 774rbeVRbtfvo2glzfCH75NelvGvlza4lsluP5ZaloaRvJpNPk8r4JK0FLLaRC2BO3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bmHfOk5T;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F24606A32E
	for <dm-devel@lists.linux.dev>; Mon, 30 Nov 2026 13:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10F24606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bmHfOk5T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796047024;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zIj32VwThA4G+wPutZ5Md2QYJbyDQ8nJTB07NHSdtWk=;
	b=bmHfOk5T9v7cP3a6UpuniploRXIEy/HRGBG9FqdRKr8jGUPilPjUolLckWwsDOgK/0InZI
	oJTAv3SyMuBXuo8jIMZyd3fjnDR+fHjTssu8M1b6nAvsuGarhB2mz9J1fifdySVs++xJvm
	9cNGsMNaqzV95SfybHqGOWt9rfbADVo=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-106-msISpUeiNR2CTfpR2ZnXdQ-1; Mon,
 30 Nov 2026 13:56:59 +0000
X-MC-Unique: msISpUeiNR2CTfpR2ZnXdQ-1
X-Mimecast-MFC-AGG-ID: msISpUeiNR2CTfpR2ZnXdQ_1796047018
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 16E7F1800C34;
	Mon, 30 Nov 2026 13:56:58 +0000 (UTC)
Received: from mpatocka-thinkpadx1carbongen12.rmtcz.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 33C4D1800543;
	Mon, 30 Nov 2026 13:56:55 +0000 (UTC)
Date: Mon, 30 Nov 2026 14:56:53 +0100 (CET)
From: Mikulas Patocka <mpatocka@redhat.com>
To: tongzhiwei <tongzhiwei@cmss.chinamobile.com>
cc: Dongsheng Yang <dongsheng.yang@linux.dev>, Zheng Gu <cengku@gmail.com>, 
    dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
    stable@vger.kernel.org
Subject: Re: [PATCH] dm-pcache: fix use-after-free of cache segments on
 teardown
In-Reply-To: <20261127032934.484-1-tongzhiwei@cmss.chinamobile.com>
Message-ID: <267d1742-767a-fa5c-f6db-d27b8547d486@redhat.com>
References: <20261127032934.484-1-tongzhiwei@cmss.chinamobile.com>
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
X-Mimecast-MFC-PROC-ID: 7fbwrhagroladakWXXXfvrKc4NhES1XNBZs-xMWMpFw_1796047018
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=US-ASCII

Hi

I accepted the patch, but it is quite a bad practice to have two static 
functions cache_exit that do the same thing. So, I made the function 
cache_exit non-static and deleted the second definition.

Mikulas



On Fri, 27 Nov 2026, tongzhiwei wrote:

> NOTE: this fix is found by LLM but reviewed by human.
> 
> pcache_cache_stop() (called from dm_pcache_dtr() BEFORE
> backing_dev_stop()) freed cache->segments via cache_exit().  An
> inflight KMEM writeback completion can still be in flight then: its
> late callback path
> 
>   req_complete_fn -> backing_dev_req_end -> writeback_end_req ->
>   writeback_ctx_end -> cache_pos_advance
> 
> dereferences dirty_tail.cache_seg (== &cache->segments[id]), already
> freed -> use-after-free.  backing_dev_stop() is the authoritative
> drain (wait_event(inflight_reqs == 0) + flush_work(req_complete_work))
> but ran after the free.
> 
> Drop the cache_exit() call from pcache_cache_stop() and free
> segments/seg_map from dm_pcache_dtr() instead, after backing_dev_stop().
> The free is a local static cache_exit() in dm_pcache.c (not exported);
> cache.c's static cache_exit() is left untouched for the start-failure
> error path (pcache_cache_start's cache_exit: label, reached only when
> cache_init() succeeded).
> 
> The other resources the late completion touches (cache_dev mapping,
> req/bvec pools, task_wq, backing dm_dev) are already released after
> the drain, so relocating segments/seg_map closes the only UAF window.
> 
> Fixes: 1d57628ff95b ("dm-pcache: add persistent cache target in device-mapper")
> Cc: stable@vger.kernel.org
> Signed-off-by: tongzhiwei <tongzhiwei@cmss.chinamobile.com>
> ---
>  drivers/md/dm-pcache/cache.c     | 2 +-
>  drivers/md/dm-pcache/dm_pcache.c | 7 +++++++
>  2 files changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/md/dm-pcache/cache.c b/drivers/md/dm-pcache/cache.c
> index b0b3e21677de..c41f7b7d1d04 100644
> --- a/drivers/md/dm-pcache/cache.c
> +++ b/drivers/md/dm-pcache/cache.c
> @@ -453,7 +453,7 @@ void pcache_cache_stop(struct dm_pcache *pcache)
>  	if (cache->req_key_tree.n_subtrees)
>  		cache_destroy_req_keys(cache);
>  
> -	cache_exit(cache);
> +	/* cache_exit() is called from dm_pcache_dtr() after backing_dev_stop(). */
>  }
>  
>  struct workqueue_struct *cache_get_wq(struct pcache_cache *cache)
> diff --git a/drivers/md/dm-pcache/dm_pcache.c b/drivers/md/dm-pcache/dm_pcache.c
> index 645fc27d82ba..b7abe585098e 100644
> --- a/drivers/md/dm-pcache/dm_pcache.c
> +++ b/drivers/md/dm-pcache/dm_pcache.c
> @@ -351,6 +351,12 @@ static void defer_req_stop(struct dm_pcache *pcache)
>  	}
>  }
>  
> +static void cache_exit(struct pcache_cache *cache)
> +{
> +	kvfree(cache->seg_map);
> +	kvfree(cache->segments);
> +}
> +
>  static void dm_pcache_dtr(struct dm_target *ti)
>  {
>  	struct dm_pcache *pcache;
> @@ -364,6 +370,7 @@ static void dm_pcache_dtr(struct dm_target *ti)
>  
>  	pcache_cache_stop(pcache);
>  	backing_dev_stop(pcache);
> +	cache_exit(&pcache->cache);
>  	cache_dev_stop(pcache);
>  
>  	pcache_destroy_args(pcache);
> -- 
> 2.43.0
> 
> 
> 

