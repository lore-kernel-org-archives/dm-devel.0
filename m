Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.230
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580884;
	b=JjQ6KGs7vc0LKeB/mKwtzI0SPcdnqsdD3ic/mhzWRk96OMgtoGjYEnkwwRyev0a3tUpW
	 6KVW2r6Xy9KbYdJCo4IqAOK+68KaXiKE4bnqpW7arRuyxZtmAryu4NxK1avQteqHVsgz9
	 QIbvJ19KCh5Ha9MBiehQEB2/eq5jE9twhAJ0CJhYMa6TQuL3Iqc0m+nDGlIjau+SxOXmD
	 IwfS2tiXUie6y33yKS+c4uslXb8HO19XaYKjfkj30eU50gOdmE+qVOAn4rK5AluPf0jfh
	 Jb/bVdu/mgh6taA+cqRygucAZks8mBYscJfdvFR9XAt8/3qYQsdo0IAeSasCgnxterQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580884;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Qi+lQmBQoWhWTFSni7OiHKsHmUv9yRcjpfBdYQ+nXTw=;
	b=OpsJqT77SpcbmxSI07BPPHvnu+PeBB0ahcX++Wbvyl5drz4l4by2ahLJKYvFufv+vnPo
	 PQUoR96mm6AuFbzeMV+1D4okPGNgezDynKvGol71cLQgFt++khWYJ53Gi3nVgwmoTPfe/
	 je6qWgcIPZwSqxV/iE3wRWV00nVZqIavpfBuK/ufwy5eG/X3Cw6NyMOFe+JliRYwhcYRf
	 P7SRN3qByzjTQgirwtisYWNNcw1Nc5XyMlhlPMIqg5NVAif5H3YONM8YoR8b/wpvdN6a+
	 HGa7sTTpsG3TTDSRdXI5gU3+uSSv6H2eEItVYtbq2vWxNqVrdjTj0zOFUtARtidDb/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TQ68BKZi;
	arc=none smtp.remote-ip=95.215.58.230
Received: from mta1.migadu.com (out-230.mta1.migadu.com [95.215.58.230])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9264606A322
	for <dm-devel@lists.linux.dev>; Sun,  6 Dec 2026 18:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9264606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TQ68BKZi
X-Envelope-To: dm-devel@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=RPwds26Sk9t9N363HxjdWfF819jT5XNXV1lwPpb7Hos=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796580882; v=1; x=1797185682;
 b=TQ68BKZi0o9Om/j2JV+zCKd54nmJX9VwazeZDohoO4MAGUbaguYnDdVTEmJP3xWOYi77vX6j
 cApSkp/BXllxcEaxRYkwZCT6GNbynYnTO8GdhvOqO3+3H7+eM3GaQMZ8QTn07Jz0/vtGBcAydYw
 M+r4mW7jXF8jqadltL7dLmO8=
X-Envelope-To: dm-devel@lists.linux.dev
Received: by mta11.migadu.com with ESMTPS id 384c1ca17fe80ed7;
	Sun, 06 Dec 2026 18:14:41 +0000
X-Mizu-Trace-ID: 384c1ca17fe80ed7
X-Migadu-Flow: FLOW_OUT
Message-ID: <92a9f57b-55a6-4f15-844d-e9f60c5d5fae@linux.dev>
Date: Sun, 6 Dec 2026 18:14:40 +0000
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
Subject: Re: [PATCH v9 17/29] scsi-multipath: clear path when device is
 blocked
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-18-john.garry@linux.dev>
 <sashiko-outbox-204054@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204054@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/8/26 21:06, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] scsi: multipath: UAF and NULL deref in scsi_device_block() on
>    removal race
> - [High] scsi: multipath: NULL deref and UAF in scsi_device_block()
>    during LUN scan
> --
> 
> commit 6f23ec119648804e57ce4572c175483a5109ea7a
> Author: John Garry <john.garry@linux.dev>
> 
> scsi-multipath: clear path when device is blocked
> 
> This commit introduces scsi_mpath_dev_clear_path() and calls it from
> scsi_device_block() to clear the active multipath device path when a SCSI
> device is blocked.
> 
>> diff --git a/drivers/scsi/scsi_lib.c b/drivers/scsi/scsi_lib.c
>> index 36bc995e4e250..1950034f580f4 100644
>> --- a/drivers/scsi/scsi_lib.c
>> +++ b/drivers/scsi/scsi_lib.c
> [ ... ]
>> @@ -3037,6 +3038,8 @@ static void scsi_device_block(struct scsi_device *sdev, void *data)
>>   		scsi_stop_queue(sdev);
>>   
>>   	mutex_unlock(&sdev->state_mutex);
>> +	if ((err == 0) && sdev->scsi_mpath_dev)
>> +		scsi_mpath_dev_clear_path(sdev->scsi_mpath_dev);
>>   
>>   	WARN_ONCE(err, "%s: failed to block %s in state %d\n",
>>   		  __func__, dev_name(&sdev->sdev_gendev), state);
> 
> [Severity: High]
> Can calling scsi_mpath_dev_clear_path() after dropping sdev->state_mutex
> race with __scsi_remove_device() and cause a use-after-free or NULL
> pointer dereference on the multipath head?
> 
> scsi_block_targets() iterates target devices via starget_for_each_device()
> without holding shost->scan_mutex.  Once scsi_device_block() unlocks
> sdev->state_mutex, __scsi_remove_device() can transition sdev->sdev_state
> from SDEV_BLOCK to SDEV_DEL and tear down the multipath head while
> starget_for_each_device() still holds a reference to sdev:
> 
> CPU0                                  CPU1
> scsi_device_block()
>    mutex_lock(&sdev->state_mutex)
>    __scsi_internal_device_block_nowait()
>    mutex_unlock(&sdev->state_mutex)
>                                        __scsi_remove_device()
>                                          mutex_lock(&sdev->state_mutex)
>                                          sdev->sdev_state = SDEV_DEL
>                                          mutex_unlock(&sdev->state_mutex)
>                                          ...
>                                          scsi_mpath_remove_device()
>                                            scsi_mpath_remove_head()
>                                              scsi_mpath_put_head()
>                                              scsi_mpath_dev->scsi_mpath_head = NULL
>    scsi_mpath_dev_clear_path()
>      mpath_clear_current_path()        <-- use-after-free on mpath_head
>      mpath_synchronize(mpath_head)     <-- NULL deref or use-after-free

I don't think that it is really viable that __scsi_remove_device() will 
be called when the device is blocked. This is the job of the LLDD not to 
do. However maybe we can be more robust here. See below.

> 
> Because scsi_mpath_remove_head() drops the reference on scsi_mpath_head
> and sets scsi_mpath_dev->scsi_mpath_head to NULL while leaving
> mpath_device.mpath_head dangling, mpath_clear_current_path() reads the
> freed mpath_device->mpath_head and mpath_synchronize() dereferences a NULL
> or freed mpath_head.
> 
>> diff --git a/drivers/scsi/scsi_multipath.c b/drivers/scsi/scsi_multipath.c
>> index 8e229357e62c5..67e9010d54782 100644
>> --- a/drivers/scsi/scsi_multipath.c
>> +++ b/drivers/scsi/scsi_multipath.c
>> @@ -240,6 +240,16 @@ static int scsi_multipath_sdev_init(struct scsi_device *sdev)
>>   	return 0;
>>   }
>>   
>> +void scsi_mpath_dev_clear_path(struct scsi_mpath_device *scsi_mpath_dev)
>> +{
>> +       struct mpath_device *mpath_device = &scsi_mpath_dev->mpath_device;
>> +       struct scsi_mpath_head *scsi_mpath_head = scsi_mpath_dev->scsi_mpath_head;
>> +       struct mpath_head *mpath_head = &scsi_mpath_head->mpath_head;
>> +
>> +       if (mpath_clear_current_path(mpath_device))
>> +               mpath_synchronize(mpath_head);
>> +}
>> +
>>   static void scsi_mpath_clone_end_io(struct bio *clone)
>>   {
>>   	struct bio *master_bio = clone->bi_private;
> 
> [Severity: High]
> What prevents scsi_device_block() from calling scsi_mpath_dev_clear_path()
> while scsi_mpath_dev_alloc() is still initializing or freeing
> sdev->scsi_mpath_dev during LUN scanning?

Again, I don't think that this is a viable scenario. I need to see if 
scsi_device_block() can avoid the mpath_clear_current_path() call to 
just keep sashiko quiet now and in future.

> 
> sdev is already linked onto starget->devices and set to SDEV_RUNNING in
> scsi_add_lun() before scsi_mpath_dev_alloc() runs.  Inside
> scsi_mpath_dev_alloc(), scsi_multipath_sdev_init() publishes
> sdev->scsi_mpath_dev before scsi_mpath_head and mpath_device.mpath_head
> are populated, and the error path in scsi_multipath_sdev_uninit() frees
> sdev->scsi_mpath_dev before clearing the pointer:
> 
> CPU0                                  CPU1
> scsi_add_lun()
>    scsi_mpath_dev_alloc()
>      scsi_multipath_sdev_init()
>        sdev->scsi_mpath_dev = ...
>                                        scsi_block_targets()
>                                          ...
>                                          scsi_device_block()
>                                            scsi_mpath_dev_clear_path()
>                                              mpath_clear_current_path()
>                                                mpath_head->current_path[node]
>                                                <-- NULL pointer dereference
>      ...
>      sdev->scsi_mpath_dev->mpath_device.mpath_head = ...
> 
> If scsi_mpath_dev_alloc() fails (for example when a LUN has no VPD page 83
> device ID) and calls scsi_multipath_sdev_uninit(), a concurrent
> scsi_device_block() also risks a use-after-free on sdev->scsi_mpath_dev.
> 

