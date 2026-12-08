Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760476;
	b=4PIuqwVfb/hsYA07ktnhFTBXx5MBJolSF0tupg0hMJc8SCGE0QoHJMdAU8hcbMhks8SZ
	 FNivNLZNEFzVi+1u2Q3t4ofJQnNG8THflZ2JcipdZEiiMGGTIgJdhZNMLsyOtyA0aq7Bn
	 nWMjtHTLq8U9V0dErlrf7prND4oCAmHp4BSw5ZhgWZbXk4lvjK89XD7IUmlTaXFENVFIc
	 cL7DKGfhQgK0fI8raWnI4ukaAvHN9ZGU9X0CkbqOc+eNlr8m+qABffJz7VS7pXwk0lb8R
	 WPfqg10poaC8eFq1sMX4DxLkoEkxaenkVasd5Gd6Z7D//tZTRek84mjjpZnU9mEgdJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760476;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=ELLq39PE3YbegRDmcT1myFy+XH0pWHGWvIvb3+Zl9es=;
	b=hCRl1cAo1dKQji2O3quo0KkKFRELM8u+51YbKZv9Ojtr/NGAEt/T4isLJphum1qU46ls
	 1nxhYSNG9puQzehWqyx+vhygV2l+UvkGpUcNjejsQ4/QEWdsxToSwhY30IK/fVDLDGPsp
	 vM7hnQbp9sxaL8EBIfwM2Dmsj/tYKJR/fqsaTRdZ/T+dy79GC+g8SuNcX3XbET++mVGS2
	 EDv22ABZrw3Pu27UKkTTddGMqRHs5J8R2yUvF9Mak30Z+QArDu1dkoIVvNJUlyB8gUBZi
	 o+bI29zTw6vD5lkVBGSzrGmxCsZLrJ70Nl5G1qEMIDLPPGhIlQSvvigHekmyao1pJew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XSWER9iO;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9AB606A333
	for <dm-devel@lists.linux.dev>; Tue,  8 Dec 2026 20:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB9AB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XSWER9iO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796760474;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ELLq39PE3YbegRDmcT1myFy+XH0pWHGWvIvb3+Zl9es=;
	b=XSWER9iO0d2igIiOQTE0z49tsWFZ0rPA7k9sMNsy72WSa0uC9vi4tPc0s10S9pQhvv+CO6
	qAaPZP0k0midQRfr2pRkSWBWhpKXKXO8XMxNfYmSFp2HdN8zP1eDFharYKZA7ASQDHHO4j
	SWG6MT5we/Q+Yvb3bm1yTVhRjX6qoTU=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-94-Mmr_tG3NOZGQ5WZtoBge1A-1; Tue,
 8 Dec 2026 20:07:49 +0000
X-MC-Unique: Mmr_tG3NOZGQ5WZtoBge1A-1
X-Mimecast-MFC-AGG-ID: Mmr_tG3NOZGQ5WZtoBge1A_1796760468
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id EB21D1920C12;
	Tue,  8 Dec 2026 20:07:47 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8BCBC30003AF;
	Tue,  8 Dec 2026 20:07:47 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6B8K7kFB196060
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 8 Dec 2026 15:07:46 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6B8K7jfs196051;
	Tue, 8 Dec 2026 15:07:45 -0500
Date: Tue, 8 Dec 2026 15:07:45 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <martin.wilck@suse.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>,
        dm-devel@lists.linux.dev, Martin Wilck <mwilck@suse.com>
Subject: Re: [PATCH v3 3/3] multipath-tools tests: add test for WWID
 unmangling
Message-ID: <axhjkTM6pqKFffTS@redhat.com>
References: <20261208141307.224909-1-mwilck@suse.com>
 <20261208141307.224909-4-mwilck@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261208141307.224909-4-mwilck@suse.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: GhT_prIu2CirGYJBE_QFFvgGVx_RFb5QxtBkaHSOqd0_1796760468
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 08, 2026 at 03:13:06PM +0100, Martin Wilck wrote:
> Add tests for the logic of the code added in the previous commit.
> 
> Signed-off-by: Martin Wilck <mwilck@suse.com>
> Reviewed-by: Benjamin Marzinski <bmarzins@redhat.com>
> ---
>  tests/Makefile        |   5 +-
>  tests/cmocka-compat.h |   1 +
>  tests/wwid-unmangle.c | 386 ++++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 390 insertions(+), 2 deletions(-)
>  create mode 100644 tests/wwid-unmangle.c
> 
> diff --git a/tests/Makefile b/tests/Makefile
> index 98a44b4..82225d6 100644
> --- a/tests/Makefile
> +++ b/tests/Makefile
> @@ -10,7 +10,7 @@ LIBDEPS += -L. -L $(mpathutildir) -L$(mpathcmddir) -lmultipath -lmpathutil -lmpa
>  
>  TESTS := uevent parser util dmevents hwtable blacklist unaligned vpd pgpolicy \
>  	 alias directio valid devt mpathvalid strbuf sysfs features cli mapinfo runner \
> -	 shared_ptr $(if $(MEMFD_SUPPORT),gpt) devmapper
> +	 shared_ptr $(if $(MEMFD_SUPPORT),gpt) devmapper wwid-unmangle

This doesn't apply to your queue branch (this one assumes "tests: add
unit tests for dm_reassign_deps() and remove_feature()" was already
applied) and the version you have applied in your tip branch is
different. At any rate, the new test looks good, so I'm fine with my
Reviewed-by staying.

>  HELPERS := test-lib.o test-log.o
>  
>  .PRECIOUS: $(TESTS:%=%-test)
> @@ -72,7 +72,8 @@ mapinfo-test_LIBDEPS = -lpthread -ldevmapper
>  runner-test_LIBDEPS = -lpthread
>  shared_ptr-test_LIBDEPS = -lpthread
>  gpt-test_OBJDEPS := $(kpartxdir)/gpt.o $(kpartxdir)/crc32.o
> -
> +wwid-unmangle-test_OBJDEPS := $(multipathdir)/discovery.o
> +wwid-unmangle-test_LIBDEPS := -lpthread
>  
>  %.o: %.c
>  	@echo building $@ because of $?

