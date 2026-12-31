Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712971;
	b=V2KDgEMDA5oCAgewtZSC1DZmx/a6ZZXqbKNPOa80mI9OY+UlBXW+D34ig8OFMSFuAPM3
	 yGJHyKI5M1t/MMb60cBIGM5UHLqZy76VV2G9nGw8ztBzgrUpSuJhlsQ2mbTmccGilGBbf
	 Iu+YRMHa/xvKCEzBGqLblYvNDeRoFi04MJcit6GoQWkyYtuR9kxwityYrP1AyZ0jpN2NS
	 /OVbdP5XMtaKQ4+io6BqKv+kcC+5fuhs54wuuDgpfZ3RAW5HGloX1ZC0uTzVZ3l1c83Je
	 auhsmn3CKHSmx/7t5tNoFlW4tYt12jmrcxBma9IE5z9EfsA62sLJFsmDpl9fBqCYBxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712971;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZQ6YIHVUPoruq3F9QzQTLsjYc+H5CN8yo9/QhDFk6+U=;
	b=41e7RGpIw7iV0J1DmYUnd56j7hSsKfnVw/yvAOz1VY2tzHI48XtswCa8Vj+98OxuhC6Z
	 WEpRe/aV0hU9mptX1HXaRCXnbPURZWUzGu4WbK6NRK+Mx/tMJZiR9CItXkLEk9ZCBZZ8D
	 OGdMpJj0lmtr6WFDrJsJdh5D8QmxEWbHsALau11chrpZnd8GhExR+gmmFT57rijkAMkBd
	 qVirAAAUkESU0pgS1VV/+pxftWny6Dhazi7Gx/aok6d046x/xppx23JknVzpc842+jcJ7
	 zNXgUG08l7P3C66DETMuRocrWeelZgHdVAQhdJzS1CkzodsL7uI0zEHXDWKTepCl0Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vzgYVSpj;
	arc=none smtp.remote-ip=95.215.58.44
Received: from out-44.mta1.migadu.com (out-44.mta1.migadu.com [95.215.58.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C48E606A31F
	for <dm-devel@lists.linux.dev>; Thu, 31 Dec 2026 10:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C48E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vzgYVSpj
X-Envelope-To: dm-devel@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=cpL/MHH07I+XMQNfwZAeggoY5VC9KCYlg9SF0DKdFoI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798712968; v=1; x=1799317768;
 b=vzgYVSpjPzTQUGyMj85CkdXsW38puEK3k2EUQXejHFvyuLQebg2f71ZK2wEPa9vJWzKzfosq
 I+9R8/d/dCbZ7eFB4brWbkSEPHzro9vl/bk2pGiZ3/03MJcZ2AQ0oBfVx9+QTa6AmKvgA5Vz1M1
 5Bbsp+mKqqxIYbQlaWbUpCB8=
X-Envelope-To: dm-devel@lists.linux.dev
Received: by mta11.migadu.com with ESMTPS id bace0f597fb3f668;
	Thu, 31 Dec 2026 10:29:28 +0000
X-Mizu-Trace-ID: bace0f597fb3f668
X-Migadu-Flow: FLOW_OUT
Message-ID: <8aa487da-c926-4efd-adba-1f1156859dee@linux.dev>
Date: Thu, 31 Dec 2026 10:29:23 +0000
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] scsi: multipath: default I/O policy to queue-depth
To: Xose Vazquez Perez <xose.vazquez@gmail.com>
Cc: Guixin Liu <kanie@linux.alibaba.com>, Daniel Wagner <wagi@monom.org>,
 Hannes Reinecke <hare@suse.de>, Martin Wilck <mwilck@suse.com>,
 Benjamin Marzinski <bmarzins@redhat.com>,
 Laurence Oberman <loberman@redhat.com>,
 Christophe Varoqui <christophe.varoqui@opensvc.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, SCSI-ML <linux-scsi@vger.kernel.org>,
 DM_DEVEL-ML <dm-devel@lists.linux.dev>
References: <20261230194502.365389-1-xose.vazquez@gmail.com>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <20261230194502.365389-1-xose.vazquez@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/30/26 19:45, Xose Vazquez Perez wrote:
> In SCSI SAN environments, NUMA affinity can be missing or uninformative
> (NUMA_NO_NODE or virtualized HBAs) and keeps I/O anchored to a single
> selected path per NUMA node rather than distributing load across multiple
> paths on the same node, while fabric congestion and controller asymmetry
> are also invisible to it.
> While multipath-tools defaults to service-time, an equivalent in-tree
> selector is still pending:
> https://lore.kernel.org/linux-nvme/20261026111019.3724465-1-kanie@linux.alibaba.com/T/,
> making queue-depth the closest practical default.
> 

I don't have any strong objection to this change. As you would have 
seen, NVMe defaults to NUMA also (which determined my choice).

You could add a kernel config option for the default, but I don't think 
that it is necessary.

Reviewed-by: John Garry <john.garry@linux.dev>

BTW, adding a "iopolicies" sysfs file would be useful, like NVMe, just 
to keep in sync. I can do that unless someone beats me to it.

> Cc: John Garry <john.garry@linux.dev>
> Cc: Guixin Liu <kanie@linux.alibaba.com>
> Cc: Daniel Wagner <wagi@monom.org>
> Cc: Hannes Reinecke <hare@suse.de>
> Cc: Martin Wilck <mwilck@suse.com>
> Cc: Benjamin Marzinski <bmarzins@redhat.com>
> Cc: Laurence Oberman <loberman@redhat.com>
> Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>
> Cc: James E.J. Bottomley <James.Bottomley@HansenPartnership.com>
> Cc: Martin K. Petersen <mkp@kernel.org>
> Cc: SCSI-ML <linux-scsi@vger.kernel.org>
> Cc: DM_DEVEL-ML <dm-devel@lists.linux.dev>
> Signed-off-by: Xose Vazquez Perez <xose.vazquez@gmail.com>
> ---
>   drivers/scsi/scsi_multipath.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/scsi/scsi_multipath.c b/drivers/scsi/scsi_multipath.c
> index 58b0be88a952..dd84a8429ae0 100644
> --- a/drivers/scsi/scsi_multipath.c
> +++ b/drivers/scsi/scsi_multipath.c
> @@ -61,7 +61,7 @@ static const struct kernel_param_ops multipath_param_ops = {
>   module_param_cb(multipath, &multipath_param_ops, &scsi_multipath, 0444);
>   MODULE_PARM_DESC(multipath, "turn on native multipath support, options: on, off, always");
>   
> -static enum mpath_iopolicy_e iopolicy = MPATH_IOPOLICY_NUMA;
> +static enum mpath_iopolicy_e iopolicy = MPATH_IOPOLICY_QD;
>   
>   static int scsi_mpath_set_iopolicy_param(const char *val, const struct kernel_param *kp)
>   {
> @@ -76,7 +76,7 @@ static int scsi_mpath_get_iopolicy_param(char *buf, const struct kernel_param *k
>   module_param_call(multipath_iopolicy, scsi_mpath_set_iopolicy_param,
>   		scsi_mpath_get_iopolicy_param, &iopolicy, 0644);
>   MODULE_PARM_DESC(multipath_iopolicy,
> -	"Default multipath I/O policy; 'numa' (default), 'round-robin' or 'queue-depth'");
> +	"Default multipath I/O policy; 'numa', 'round-robin' or 'queue-depth' (default)");
>   
>   static int scsi_mpath_unique_lun_id(struct scsi_device *sdev)
>   {

